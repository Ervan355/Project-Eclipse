using UnityEngine;
using ProjectEclipse.Player;

namespace ProjectEclipse.UI
{
    /// <summary>
    /// Thin adapter for Unity UI buttons and joystick packages.
    /// Hook button PointerDown/PointerUp events to the matching methods.
    /// </summary>
    public class MobileControlRelay : MonoBehaviour
    {
        [SerializeField] private PlayerMovement movement;

        public void SetMoveX(float value, float currentY)
        {
            if (movement != null)
                movement.SetMoveInput(new Vector2(value, currentY));
        }

        public void SetMoveY(float value, float currentX)
        {
            if (movement != null)
                movement.SetMoveInput(new Vector2(currentX, value));
        }

        public void SetMoveVector(Vector2 value)
        {
            if (movement != null)
                movement.SetMoveInput(value);
        }

        public void SprintDown() { if (movement != null) movement.SetSprint(true); }
        public void SprintUp() { if (movement != null) movement.SetSprint(false); }
        public void TacticalSprintDown() { if (movement != null) movement.SetTacticalSprint(true); }
        public void TacticalSprintUp() { if (movement != null) movement.SetTacticalSprint(false); }
        public void CrouchDown() { if (movement != null) movement.SetCrouch(true); }
        public void CrouchUp() { if (movement != null) movement.SetCrouch(false); }
        public void Jump() { if (movement != null) movement.RequestJump(); }
        public void Slide() { if (movement != null) movement.RequestSlide(); }
        public void Dive() { if (movement != null) movement.RequestDive(); }
    }
}
