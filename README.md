# LSB Image Steganography in C

A C-based Image Steganography project that hides secret text files inside 24-bit BMP images using the Least Significant Bit (LSB) technique. The project implements encoding and decoding functionalities to embed and retrieve hidden data without significantly affecting the visual quality of the original image.

## 📌 Features

- **LSB Encoding & Decoding** – Hides and extracts secret data using the least significant bits of image data.
- **Binary File Handling** – Reads and writes image and secret file data using binary file operations.
- **Magic String Verification** – Uses a magic string (`#*`) to identify whether an image contains hidden data.
- **BMP Header Preservation** – Preserves the 54-byte BMP header to maintain the original image structure.
- **Image Capacity Validation** – Checks whether the source image has sufficient capacity to store the secret data.
- **File Extension Handling** – Encodes and extracts the secret file extension information.
- **File Size Encoding** – Stores the secret file size to ensure complete data extraction.
- **Custom Output Filename** – Allows users to specify output filenames during encoding and decoding.
- **Command-Line Interface** – Supports encoding and decoding through command-line arguments.
- **Modular Programming** – Separates encoding and decoding functionalities for better code readability and maintainability.
- **Automated Compilation** – Uses a Makefile to simplify the compilation process.

## 📁 Project Structure

```text
LSB-Image-Steganography/
│
├── main.c          # Command-line interface and argument validation
├── encode.c        # LSB encoding implementation
├── encode.h        # Encoding function declarations
├── decode.c        # LSB decoding implementation
├── decode.h        # Decoding function declarations
├── common.h        # Common definitions and magic string
├── types.h         # User-defined data types and enums
├── Makefile        # Automated compilation
├── beautiful.bmp   # Original source image
├── secret.txt      # Secret text file
├── Stego.bmp       # Encoded image
├── decoded.txt     # Extracted secret data
└── README.md       # Project documentation
```

## 🛠️ Technologies Used

- **Programming Language:** C
- **Compiler:** GCC
- **Operating System:** Linux / Ubuntu / WSL
- **Build Tool:** Makefile
- **Image Format:** 24-bit uncompressed BMP with a standard 54-byte header
- **Concepts:** File Handling, Binary File Operations, Bit Manipulation, Pointers, Structures, Enumerations, Command-Line Arguments and LSB Steganography.

## ⚙️ How It Works

The project uses the Least Significant Bit (LSB) technique to embed secret information inside BMP images.

In a 24-bit BMP image, each pixel consists of three bytes representing Blue, Green and Red color components. By modifying the least significant bit of individual image bytes, secret information can be embedded without significantly changing the appearance of the image.

### LSB Encoding Example

Consider the character `A`, whose ASCII value is 65.

```text
Character    : A
ASCII Value  : 65
Binary Value : 01000001
```

The implementation embeds bits starting from the least significant bit of the secret byte.

```text
Original Image Bytes    Modified Image Bytes

10110110                10110111
11001011                11001010
11100100                11100100
10010111                10010110
10101010                10101010
11001101                11001100
11110000                11110001
10011001                10011000
```

Only the least significant bit of each image byte is modified.

One byte of secret data requires eight bytes of image data.

## 🔐 Encoding Process

1. Read and validate the command-line arguments.
2. Validate the source image and secret file extensions.
3. Open the source image, secret file and output image.
4. Calculate the available image capacity.
5. Check whether the image can accommodate the secret data.
6. Copy the 54-byte BMP header without modification.
7. Encode the magic string (`#*`).
8. Encode the secret file extension size.
9. Encode the secret file extension.
10. Encode the secret file size.
11. Embed the secret file contents using LSB manipulation.
12. Copy the remaining image data.
13. Generate the final stego image.

### Encoding Data Sequence

```text
BMP Header
    ↓
Magic String
    ↓
Secret File Extension Size
    ↓
Secret File Extension
    ↓
Secret File Size
    ↓
Secret File Data
    ↓
Remaining Image Data
    ↓
Stego Image
```

## 🔓 Decoding Process

1. Read and validate the command-line arguments.
2. Open the stego image in binary mode.
3. Skip the 54-byte BMP header.
4. Extract and verify the magic string.
5. Decode the secret file extension size.
6. Decode the secret file extension.
7. Decode the secret file size.
8. Extract hidden data from the least significant bits.
9. Reconstruct the original secret data.
10. Write the extracted data into the output text file.

### Decoding Data Sequence

```text
Stego Image
    ↓
Skip BMP Header
    ↓
Verify Magic String
    ↓
Decode Extension Size
    ↓
Decode Extension
    ↓
Decode File Size
    ↓
Decode Secret Data
    ↓
Recovered Secret File
```

## 📐 Image Capacity Calculation

For a 24-bit BMP image, the nominal image capacity calculated by the program is:

```text
Image Capacity = Width × Height × 3
```

The required encoding capacity is calculated as:

```text
Magic String        = 2 × 8 bytes
File Extension Size = 32 bytes
File Extension      = 4 × 8 bytes
Secret File Size    = 32 bytes
Secret File Data    = Secret File Size × 8 bytes
```

Therefore:

```text
Required Capacity = 112 + (Secret File Size × 8)
```

The encoding process proceeds only when the calculated image capacity is sufficient and the secret file is within the supported size limit.

## 📋 Prerequisites

Before running the project, make sure you have:

- GCC compiler
- GNU Make
- Linux, Ubuntu, WSL or a Unix-like environment
- A compatible 24-bit uncompressed BMP image
- A secret text file
- Sufficient image capacity to store the secret data

## 🛠️ Build Instructions

### Method 1: Using Makefile

Compile the project using:

```bash
make
```

This generates an executable named `steg`.

To remove the executable and object files:

```bash
make clean
```

To rebuild the entire project:

```bash
make clean
make
```

### Method 2: Using GCC

The project can also be compiled manually:

```bash
gcc main.c encode.c decode.c -o steg
```

## 🚀 Usage

### 1. Encoding

Use the `-e` option to hide a secret text file inside a BMP image.

**Syntax:**

```bash
./steg -e <source_image.bmp> <secret_file.txt> [output_image.bmp]
```

**Example:**

```bash
./steg -e beautiful.bmp secret.txt Stego.bmp
```

If the output image filename is not provided:

```bash
./steg -e beautiful.bmp secret.txt
```

The program uses the default output filename:

```text
Stego.bmp
```

### 2. Decoding

Use the `-d` option to extract hidden data from the stego image.

**Syntax:**

```bash
./steg -d <stego_image.bmp> [output_file.txt]
```

**Example:**

```bash
./steg -d Stego.bmp decoded.txt
```

If the output filename is not provided:

```bash
./steg -d Stego.bmp
```

The program uses the default output filename:

```text
Decode.txt
```

### 3. Verify the Decoded Data

Display the extracted secret message:

```bash
cat decoded.txt
```

Compare the original and decoded files:

```bash
diff secret.txt decoded.txt
```

If both files contain identical data, the `diff` command produces no output.

## 🖼️ Sample Input and Output

### Original Source Image

![Original Image](beautiful.bmp)

### Secret File

```text
hello
```

### Encoded Image

![Stego Image](Stego.bmp)

The encoded image contains the hidden secret message while maintaining nearly the same visual appearance as the original image.

### Decoded Output

```text
hello
```

## ⚠️ Important Notes and Limitations

- The cover image should be a 24-bit uncompressed BMP image with a standard 54-byte header.
- The current implementation supports `.txt` secret files.
- The maximum supported secret file size is 100 bytes.
- The cover image must have sufficient capacity to store the secret data and associated metadata.
- The project preserves the original BMP header.
- The magic string is used for identifying embedded data, not for authentication.
- LSB steganography provides data hiding, not encryption.
- Image resizing, compression or pixel modification may damage the embedded secret data.
- The current implementation extracts the stored file extension but does not automatically append it to the output filename.

## 🎯 Key Challenges and Learnings

- Implementing bit-level encoding and decoding using bitwise operators.
- Understanding the internal structure of BMP images.
- Preserving image quality while modifying image data.
- Handling binary files using `fopen()`, `fread()` and `fwrite()`.
- Managing file positions using `fseek()`, `ftell()` and `rewind()`.
- Implementing image capacity calculations.
- Encoding and decoding file metadata.
- Validating command-line arguments and file extensions.
- Organizing source code through modular programming.
- Managing compilation dependencies using Makefile.

## 🎯 Learning Outcomes

Through this project, the following concepts were implemented and practiced:

- Advanced C programming
- Binary file handling
- Bitwise operators and bit manipulation
- Pointers and structures
- Enumerations and user-defined data types
- Command-line argument handling
- BMP image file structure
- LSB-based data encoding and decoding
- File extension and size handling
- File pointer operations
- Error handling and input validation
- Modular programming
- Automated compilation using Makefile

## 🎯 Project Objective

The objective of this project is to understand how secret information can be embedded inside digital images at the bit level using the Least Significant Bit (LSB) technique.

The project provides practical experience in C programming, binary file handling, bit manipulation, image data processing and low-level programming while demonstrating the fundamental principles of digital steganography.

## 📌 Future Enhancements

- Support for additional secret file formats such as PDF, PNG, JPG, CSV, MP3 and other binary files.
- Support for additional cover image formats.
- Remove the fixed 100-byte secret file size limitation.
- Password-based authentication.
- Encryption of secret data before embedding.
- Automatic restoration of the original file extension.
- Improved BMP header validation.
- Improved error handling and resource management.
- Graphical User Interface (GUI).
- Randomized LSB embedding techniques.

## 👨‍💻 Author

**Hari Prasad Reddy**

C Programmer | Aspiring Embedded Software Engineer
