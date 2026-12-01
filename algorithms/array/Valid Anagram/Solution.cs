public class Solution {
    public bool IsAnagram(string s, string t) {
        if (s.Length != t.Length) return false;
        var hash = new Dictionary<char, int>();

        foreach (char c in s) hash[c] = hash.GetValueOrDefault(c) + 1;
        foreach (char c in t) {
            if (!hash.TryGetValue(c, out int count) || count == 0) return false;
            hash[c] -= 1;
        }

        return true;
    }
}
