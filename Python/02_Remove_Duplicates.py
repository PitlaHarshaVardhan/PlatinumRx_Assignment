# ==============================================================================
# PlatinumRx Data Analyst Assignment - Phase 3
# Python Script: Remove Duplicates
# Goal: Take a string and remove duplicate characters using a loop.
# ==============================================================================

def remove_duplicates(input_string: str) -> str:
    """
    Removes duplicate characters from a string while preserving the original order.
    
    Args:
        input_string (str): The original string.
        
    Returns:
        str: A new string with duplicates removed.
    """
    # Defensive programming: type check
    if not isinstance(input_string, str):
        return "Error: Input must be a string."
        
    result = ""
    
    # Logic: loop through every character in the string
    for char in input_string:
        # Check if the character is not already in the result string
        if char not in result:
            result += char
            
    return result

# --- Testing / Execution ---
if __name__ == "__main__":
    print("-" * 30)
    print("Testing Remove Duplicates")
    print("-" * 30)
    
    test_cases = [
        "platinumrx", 
        "data analyst", 
        "hello world", 
        "AABBCCDDEE", 
        "aA",   # Case sensitive check
        "",     # Empty string check
        12345   # Type error check
    ]
    
    for case in test_cases:
        if isinstance(case, str):
            display_case = f'"{case}"'
        else:
            display_case = str(case)
            
        result = remove_duplicates(case)
        print(f"Input: {display_case:<15}  -->  Output: '{result}'")
