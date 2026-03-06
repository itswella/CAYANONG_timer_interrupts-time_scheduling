.syntax unified
.cpu cortex-m4
.thumb

.global my_strcpy
.global my_capitalize

// void my_strcpy(const char *src, char *dst)
my_strcpy:
loop:
    LDRB r2, [r0]        // Load byte from src
    ADDS r0, r0, #1       // Increment src pointer
    STRB r2, [r1]         // Store byte to dst
    ADDS r1, r1, #1        // Increment dst pointer
    CMP r2, #0            // Check for null terminator
    BNE loop              // If not zero, continue
    BX lr                 // Return


// void my_capitalize(char *str)
my_capitalize:
cap_loop:
    LDRB r1, [r0]          // Load character
    CMP r1, #'a'           // Compare with 'a'
    BLO cap_skip           // If lower, skip
    CMP r1, #'z'           // Compare with 'z'
    BHI cap_skip           // If higher, skip
    SUBS r1, r1, #32         // Convert to uppercase
    STRB r1, [r0]            // Store back

cap_skip:
    ADDS r0, r0, #1          // Next character
    CMP r1, #0               // End of string?
    BNE cap_loop             // If not zero, repeat
    BX lr                    // Return
