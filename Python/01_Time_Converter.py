# ==============================================================================
# PlatinumRx Data Analyst Assignment - Phase 3
# Python Script: Time Converter
# Goal: Convert integer minutes (e.g., 130) into "X hrs Y minutes"
# ==============================================================================

def convert_minutes(total_minutes: int) -> str:
    """
    Converts total minutes into a formatted string 'X hrs Y minutes'.
    
    Args:
        total_minutes (int): The total number of minutes.
        
    Returns:
        str: A string in the format 'X hrs Y minutes'.
    """
    # Defensive programming: type check
    if not isinstance(total_minutes, int):
        return "Error: Input must be an integer."
        
    # Handle negative inputs gracefully
    if total_minutes < 0:
        return "Error: Minutes cannot be negative."

    # Logic:
    # Floor division (//) gives the total whole hours.
    # Modulo (%) gives the remainder, which are the leftover minutes.
    hours = total_minutes // 60
    minutes = total_minutes % 60
    
    return f"{hours} hrs {minutes} minutes"

# --- Testing / Execution ---
if __name__ == "__main__":
    print("-" * 30)
    print("Testing Time Converter")
    print("-" * 30)
    
    test_cases = [130, 60, 45, 0, 1500, -10, "130"]
    
    for case in test_cases:
        try:
            result = convert_minutes(case)
            print(f"Input: {case:>5}  -->  Output: {result}")
        except Exception as e:
            print(f"Input: {case:>5}  -->  Output: Expected integer, got error")
