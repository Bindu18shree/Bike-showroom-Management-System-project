package com.xworkz.bikeshowroom.restController;

import com.xworkz.bikeshowroom.service.BikeShowRoomService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/")
public class UserRestController {

    @Autowired
    BikeShowRoomService showRoomService;

    @GetMapping(value = "user/email", produces = MediaType.APPLICATION_JSON_VALUE)
    public String userEmailExists(@RequestParam String email) {

        Long isEmailExists = showRoomService.isUserEmailExists(email);
        if (isEmailExists > 0) {
            return "Email already exists";
        } else {
            return "";
        }
    }

    @GetMapping(value = "userNotExists/email", produces = MediaType.APPLICATION_JSON_VALUE)
    public String userDoesNotExit(@RequestParam String email) {

        Long isEmailExists = showRoomService.isUserEmailExists(email);
        if (isEmailExists == 0) {
            return "Email does not exists";
        } else {
            return "";
        }
    }

    @GetMapping(value = "phoneNumber/{phoneNumber}", produces = MediaType.APPLICATION_JSON_VALUE)
    public String userContactNumberCheck(@PathVariable Long phoneNumber) {

        Long isContactExists = showRoomService.isUserContactExists(phoneNumber);

        if (isContactExists > 0) {
            return "Contact Number already exists";
        } else {
            return "";
        }
    }
}
