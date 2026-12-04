/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public int val;
 *     public ListNode next;
 *     public ListNode(int val=0, ListNode next=null) {
 *         this.val = val;
 *         this.next = next;
 *     }
 * }
 */
public class Solution {
    public ListNode SwapPairs(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode curr = head;
        ListNode prev = null;
        head = curr.next;
        while (curr != null) {
            ListNode next = curr.next;
            if (next != null) {
                curr.next = next.next;
                next.next = curr;
                if (prev != null) prev.next = next;
                prev = curr;
                curr = curr.next;
            } 
            else curr = curr.next;
        }
        return head;
    }
}