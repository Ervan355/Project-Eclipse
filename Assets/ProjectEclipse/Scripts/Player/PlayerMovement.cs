using UnityEngine;

namespace ProjectEclipse.Player
{
    /// <summary>
    /// Initial first-person movement prototype for Project Eclipse.
    /// Requires a CharacterController and a camera pivot assigned in the Inspector.
    /// Input is supplied through public methods so mobile UI can drive the controller.
    /// This is a foundation, not the final Omnimovement implementation.
    /// </summary>
    [RequireComponent(typeof(CharacterController))]
    public class PlayerMovement : MonoBehaviour
    {
        [Header("References")]
        [SerializeField] private Transform cameraPivot;

        [Header("Movement")]
        [SerializeField, Min(0f)] private float walkSpeed = 4.2f;
        [SerializeField, Min(0f)] private float sprintSpeed = 6.5f;
        [SerializeField, Min(0f)] private float tacticalSprintSpeed = 7.8f;
        [SerializeField, Min(0f)] private float crouchSpeed = 2.2f;
        [SerializeField, Min(0f)] private float acceleration = 18f;
        [SerializeField, Min(0f)] private float airControl = 0.45f;

        [Header("Jump and Gravity")]
        [SerializeField, Min(0f)] private float jumpHeight = 1.15f;
        [SerializeField] private float gravity = -24f;

        [Header("Slide")]
        [SerializeField, Min(0f)] private float slideSpeed = 9f;
        [SerializeField, Min(0f)] private float slideDuration = 0.75f;
        [SerializeField, Min(0f)] private float slideCooldown = 0.35f;

        [Header("Dive")]
        [SerializeField, Min(0f)] private float diveSpeed = 8.5f;
        [SerializeField, Min(0f)] private float diveDuration = 0.55f;

        [Header("Camera")]
        [SerializeField, Min(1f)] private float normalFov = 80f;
        [SerializeField, Min(1f)] private float sprintFov = 88f;
        [SerializeField, Min(0.01f)] private float fovLerpSpeed = 8f;

        private CharacterController controller;
        private Camera playerCamera;
        private Vector2 moveInput;
        private Vector3 planarVelocity;
        private float verticalVelocity;
        private float slideTimer;
        private float slideCooldownTimer;
        private float diveTimer;
        private float originalHeight;
        private Vector3 originalCenter;
        private bool sprintHeld;
        private bool tacticalSprintHeld;
        private bool crouchHeld;
        private bool keyboardSprintHeld;
        private bool keyboardTacticalSprintHeld;
        private bool keyboardCrouchHeld;
        private bool jumpQueued;
        private bool slideQueued;
        private bool diveQueued;
        private bool isSliding;
        private bool isDiving;

        public bool IsSliding => isSliding;
        public bool IsDiving => isDiving;
        public bool IsGrounded => controller != null && controller.isGrounded;

        private void Awake()
        {
            controller = GetComponent<CharacterController>();
            originalHeight = controller.height;
            originalCenter = controller.center;

            if (cameraPivot != null)
                playerCamera = cameraPivot.GetComponentInChildren<Camera>();

            if (playerCamera != null)
                playerCamera.fieldOfView = normalFov;
        }

        private void Update()
        {
            if (controller == null) return;

            // Keyboard fallback is intended for Editor testing.
            ReadKeyboardFallback();
            UpdateTimers();
            HandleActionRequests();
            MoveCharacter();
            UpdateCameraFov();
        }

        private void ReadKeyboardFallback()
        {
#if ENABLE_LEGACY_INPUT_MANAGER
            if (moveInput.sqrMagnitude < 0.001f)
                moveInput = new Vector2(Input.GetAxisRaw("Horizontal"), Input.GetAxisRaw("Vertical"));

            keyboardSprintHeld = Input.GetKey(KeyCode.LeftShift);
            keyboardTacticalSprintHeld = Input.GetKey(KeyCode.LeftControl);
            keyboardCrouchHeld = Input.GetKey(KeyCode.C);
            if (Input.GetButtonDown("Jump")) jumpQueued = true;
            if (Input.GetKeyDown(KeyCode.LeftAlt)) slideQueued = true;
            if (Input.GetKeyDown(KeyCode.V)) diveQueued = true;
#endif
        }

        private void UpdateTimers()
        {
            if (slideCooldownTimer > 0f)
                slideCooldownTimer -= Time.deltaTime;

            if (isSliding)
            {
                slideTimer -= Time.deltaTime;
                if (slideTimer <= 0f)
                    EndLowProfileMove();
            }

            if (isDiving)
            {
                diveTimer -= Time.deltaTime;
                if (diveTimer <= 0f)
                    EndLowProfileMove();
            }
        }

        private void HandleActionRequests()
        {
            if (jumpQueued && controller.isGrounded && !isSliding && !isDiving)
                verticalVelocity = Mathf.Sqrt(jumpHeight * -2f * gravity);
            jumpQueued = false;

            if (slideQueued)
            {
                TryStartSlide();
                slideQueued = false;
            }

            if (diveQueued)
            {
                TryStartDive();
                diveQueued = false;
            }
        }

        private void MoveCharacter()
        {
            Vector3 input = new Vector3(moveInput.x, 0f, moveInput.y);
            input = Vector3.ClampMagnitude(input, 1f);
            Vector3 wishDirection = transform.TransformDirection(input);

            if (isSliding || isDiving)
            {
                // Preserve momentum during the short movement action.
                float actionSpeed = isSliding ? slideSpeed : diveSpeed;
                planarVelocity = Vector3.MoveTowards(
                    planarVelocity,
                    wishDirection.sqrMagnitude > 0.01f ? wishDirection * actionSpeed : planarVelocity,
                    acceleration * 0.35f * Time.deltaTime);
            }
            else
            {
                float targetSpeed = (crouchHeld || keyboardCrouchHeld) ? crouchSpeed :
                    (tacticalSprintHeld || keyboardTacticalSprintHeld) ? tacticalSprintSpeed :
                    (sprintHeld || keyboardSprintHeld) ? sprintSpeed : walkSpeed;

                Vector3 targetVelocity = wishDirection * targetSpeed;
                float control = controller.isGrounded ? 1f : airControl;
                planarVelocity = Vector3.MoveTowards(
                    planarVelocity,
                    targetVelocity,
                    acceleration * control * Time.deltaTime);
            }

            if (controller.isGrounded && verticalVelocity < 0f)
                verticalVelocity = -2f;
            else
                verticalVelocity += gravity * Time.deltaTime;

            Vector3 velocity = planarVelocity + Vector3.up * verticalVelocity;
            controller.Move(velocity * Time.deltaTime);

        }

        private void TryStartSlide()
        {
            if (!controller.isGrounded || isSliding || isDiving || slideCooldownTimer > 0f)
                return;

            Vector3 direction = planarVelocity.sqrMagnitude > 0.2f
                ? planarVelocity.normalized
                : transform.forward;

            planarVelocity = direction * slideSpeed;
            isSliding = true;
            slideTimer = slideDuration;
            slideCooldownTimer = slideCooldown;
            SetControllerHeight(originalHeight * 0.55f);
        }

        private void TryStartDive()
        {
            if (!controller.isGrounded || isSliding || isDiving)
                return;

            Vector3 direction = planarVelocity.sqrMagnitude > 0.2f
                ? planarVelocity.normalized
                : transform.forward;

            planarVelocity = direction * diveSpeed;
            isDiving = true;
            diveTimer = diveDuration;
            SetControllerHeight(originalHeight * 0.45f);
        }

        private void EndLowProfileMove()
        {
            isSliding = false;
            isDiving = false;
            SetControllerHeight(originalHeight);
        }

        private void SetControllerHeight(float height)
        {
            controller.height = height;
            controller.center = new Vector3(
                originalCenter.x,
                originalCenter.y - (originalHeight - height) * 0.5f,
                originalCenter.z);
        }

        private void UpdateCameraFov()
        {
            if (playerCamera == null) return;

            float target = sprintHeld || tacticalSprintHeld || keyboardSprintHeld || keyboardTacticalSprintHeld || isSliding
                ? sprintFov
                : normalFov;

            playerCamera.fieldOfView = Mathf.Lerp(
                playerCamera.fieldOfView,
                target,
                fovLerpSpeed * Time.deltaTime);
        }

        public void SetMoveInput(Vector2 value) => moveInput = Vector2.ClampMagnitude(value, 1f);
        public void SetSprint(bool held) => sprintHeld = held;
        public void SetTacticalSprint(bool held) => tacticalSprintHeld = held;
        public void SetCrouch(bool held) => crouchHeld = held;
        public void RequestJump() => jumpQueued = true;
        public void RequestSlide() => slideQueued = true;
        public void RequestDive() => diveQueued = true;

        public void CancelPendingMovementActions()
        {
            slideQueued = false;
            diveQueued = false;
            jumpQueued = false;
        }
    }
}
