package com.example.demo01.controller;

import com.example.demo01.dto.BoardDTO;
import com.example.demo01.dto.PageDTO;
import com.example.demo01.model.BoardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;


@Controller
@RequestMapping("board/")
public class BoardController {
    @Autowired
    private BoardService bservice;

    // 게시글 추가
    @PostMapping("insert")
    public String insert(@ModelAttribute BoardDTO board) {
        bservice.insert(board);
        return "redirect:/board/list";
    }

    @GetMapping("list")
    public String list(Model model, @RequestParam(value = "pageNum", defaultValue = "1") String pageNum, @RequestParam(value = "searchField", defaultValue = "") String searchField, @RequestParam(value = "searchWord", defaultValue = "") String searchWord) {
        int currentPage = Integer.parseInt(pageNum);
        int pageSize = 5;
        HashMap<String, Object> hm = new HashMap<String, Object>();
        int pageStart = (currentPage - 1) * pageSize;//1번 페이지 -> 0 , 2번페이지 -> 5, 3번페이지 -> 10
        hm.put("pageStart", pageStart);
        hm.put("pageSize", pageSize);
        hm.put("searchField", searchField);
        hm.put("searchWord", searchWord);

        List<BoardDTO> arr = bservice.list(hm);
        int count = bservice.searchCount(hm);
        PageDTO pageDTO = new PageDTO(count, currentPage, pageSize);
        pageDTO.setSearchField(searchField);
        pageDTO.setSearchWord(searchWord);
        pageDTO.setCurrentPage(currentPage);

        model.addAttribute("boards", arr);
        model.addAttribute("p", pageDTO);
        model.addAttribute("count", count);
        return "board/boardList";
    }

    @GetMapping("insert")
    public String insert() {
        return "board/boardInsert";
    }

    @GetMapping("view")
    public String view(int num, Model model) {
        BoardDTO board = bservice.view(num);
        model.addAttribute("board", board);
        return "board/boardView";
    }

    @DeleteMapping("delete/{num}")
    @ResponseBody
    public ResponseEntity<String> delete(@PathVariable("num") int num) {
        bservice.delete(num);
        return new ResponseEntity<>(Integer.valueOf(num).toString(), HttpStatus.OK);
    }

    @GetMapping("update/{num}")
    public String update(@PathVariable("num") int num, Model model) {

        BoardDTO board = bservice.view(num);
        model.addAttribute("board", board);
        return "board/boardUpdate";
    }

    @PutMapping("update")
    @ResponseBody
    public ResponseEntity<String> update(@RequestBody BoardDTO board) {
        bservice.update(board);
        return new ResponseEntity<>(Integer.valueOf(board.getNum()).toString(), HttpStatus.OK);
    }

}
