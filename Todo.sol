// SPDX-License-Identifier: MIT
pragma solidity ^0.8.8;

contract Todo {
    struct TodoList {
        string text;
        bool isCompleted;
    }

    TodoList[] public todo;

    // Add a new todo
    function addToDo(string memory _text) public {
        todo.push(TodoList(_text, false));
    }

    // View all todos
    function viewTodoList() public view returns (TodoList[] memory) {
        return todo;
    }

    // Mark a todo as completed by text
    function markCompleted(string memory _text) public {
        for (uint i = 0; i < todo.length; i++) {
            if (keccak256(bytes(todo[i].text)) == keccak256(bytes(_text))) {
                todo[i].isCompleted = true;
               break ;
            }
        }
    }
}
