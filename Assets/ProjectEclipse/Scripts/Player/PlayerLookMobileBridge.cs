using UnityEngine;

namespace ProjectEclipse.Player
{
    /// <summary>
    /// Receives pointer delta from a mobile look area and rotates the player/camera.
    /// Connect a UI drag handler to AddLookDelta.
    /// </summary>
    public class PlayerLookMobileBridge : MonoBehaviour
    {
        [SerializeField] private Transform playerBody;
        [SerializeField] private Transform cameraPivot;
        [SerializeField, Min(0f)] private float sensitivity = 0.12f;
        [SerializeField] private bool invertY;

        private float pitch;
        private Vector2 pendingDelta;

        public void AddLookDelta(Vector2 delta)
        {
            pendingDelta += delta;
        }

        private void LateUpdate()
        {
            if (playerBody == null || cameraPivot == null)
            {
                pendingDelta = Vector2.zero;
                return;
            }

            float yaw = pendingDelta.x * sensitivity;
            float vertical = pendingDelta.y * sensitivity * (invertY ? 1f : -1f);

            playerBody.Rotate(Vector3.up, yaw, Space.Self);
            pitch = Mathf.Clamp(pitch + vertical, -85f, 85f);
            cameraPivot.localRotation = Quaternion.Euler(pitch, 0f, 0f);

            pendingDelta = Vector2.zero;
        }

        public void SetSensitivity(float value)
        {
            sensitivity = Mathf.Max(0f, value);
        }

        public void SetInvertY(bool value)
        {
            invertY = value;
        }
    }
}
