package com.example.demo01.controller;

import com.example.demo01.dto.BoardDTO;
import com.example.demo01.dto.CommentDTO;
import com.example.demo01.dto.MemberDTO;
import com.example.demo01.model.BoardService;
import com.example.demo01.model.CommentService;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;

@RestController
@RequestMapping("reply/")
@RequiredArgsConstructor
public class CommentController {

    private final CommentService commentService;
    private final BoardService boardService;

    @PostMapping("commentInsert")
    public String commentInsert(@RequestBody CommentDTO comment, HttpSession session) {
        String id = ((MemberDTO) session.getAttribute("sMember")).getId();
        System.out.println(id);
        System.out.println(comment.getBnum());
        comment.setUserid(id);
        commentService.insert(comment);
        return "success";
    }

    // 댓글 전체보기
    @GetMapping("commentList/{bnum}")
    @ResponseBody
    public HashMap<String, Object> getCommentList(Model model, @PathVariable int bnum) {
        List<CommentDTO> clist = commentService.selectAll(bnum);
        BoardDTO board = boardService.view(bnum);
        HashMap<String, Object> hm = new HashMap<String, Object>();
        int count = board.getReplyCnt();
        hm.put("carr", clist);
        hm.put("count", count);
        model.addAttribute("comments", clist);
        return hm;
    }

    @GetMapping("commentCount/{num}")
    public ResponseEntity<Integer> getCommentCount(Model model, @PathVariable int num) {
        int cCount = commentService.commentCount(num);
        model.addAttribute("cCount", cCount);
        return new ResponseEntity<>(cCount, HttpStatus.OK);
    }


    @DeleteMapping("delete/{cnum}")
    @ResponseBody
    public ResponseEntity<Integer> deleteComment(Model model, @PathVariable int bnum, @PathVariable int cnum) {
        commentService.commentDelete(cnum);
        return new ResponseEntity<>(cnum, HttpStatus.OK);
    }
}
