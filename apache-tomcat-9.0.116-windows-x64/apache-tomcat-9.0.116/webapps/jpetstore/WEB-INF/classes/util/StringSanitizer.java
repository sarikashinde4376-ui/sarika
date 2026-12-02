package util;

public class StringSanitizer {
    /**
     * Removes emojis and most non-ASCII symbols from a string.
     * Keeps basic punctuation, numbers, and letters.
     */
    public static String removeEmojisAndSymbols(String input) {
        if (input == null) return null;
        // Remove all non-ASCII and most symbols (keeps basic punctuation)
        return input.replaceAll("[\p{So}\p{Cn}\p{Cs}\p{Co}\p{C}\p{M}\uD83C-\uDBFF\uDC00-\uDFFF]+", "")
                    .replaceAll("[^\x00-\x7F]+", "");
    }
}
