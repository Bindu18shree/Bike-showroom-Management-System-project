package com.xworkz.bikeshowroom.restController;

import com.xworkz.bikeshowroom.dto.AddBikeDto;
import com.xworkz.bikeshowroom.entity.AddBikeEntity;
import com.xworkz.bikeshowroom.service.BikeShowRoomService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/")
public class AdminRestController {

    @Autowired
    BikeShowRoomService showRoomService;

    @GetMapping(value = "email", produces = MediaType.APPLICATION_JSON_VALUE)
    public String generateOtp(@RequestParam String email) {

        Long isEmailExists = showRoomService.isEmailExists(email);
        if (isEmailExists == 1) {
            return "";
        } else {
            return "Email does not exist";
        }
    }

    @GetMapping(value = "branch/{branch}", produces = MediaType.APPLICATION_JSON_VALUE)
    public String branchExistCheck(@PathVariable String branch) {

        Long isBranchExists = showRoomService.isBranchExists(branch);

        if (isBranchExists > 0) {
            return "Branch already exists";
        } else {
            return "";
        }
    }

    @GetMapping(value = "contactNumber/{contactNumber}", produces = MediaType.APPLICATION_JSON_VALUE)
    public String contactNumberCheck(@PathVariable Long contactNumber) {

        Long isContactExists = showRoomService.isContactNumberExists(contactNumber);

        if (isContactExists > 0) {
            return "Contact Number already exists";
        } else {
            return "";
        }
    }

    @GetMapping(value = "bikeName/{bikeName}", produces = MediaType.APPLICATION_JSON_VALUE)
    public String bikeExists(@PathVariable String bikeName) {

        Long isBikeExists = showRoomService.isBikeExists(bikeName);

        if (isBikeExists > 0) {
            return "Bike already exists";
        } else {
            return "";
        }
    }

    @GetMapping(value = "showroom/bikeName/{bikeName}", produces = MediaType.APPLICATION_JSON_VALUE)
    public String bikeExistsInShowroom(@PathVariable String bikeName) {

        Long isBikeExists = showRoomService.isBikeExistsInShowrrom(bikeName);

        if (isBikeExists > 0) {
            return "Bike already assigned";
        } else {
            return "";
        }
    }

    @GetMapping(value = "user/bikeName/{bikeName}", produces = MediaType.APPLICATION_JSON_VALUE)
    public String getShowroomByBikeId(@PathVariable String bikeName) {

        String showroomName = showRoomService.getShowroomNameByBikeId(bikeName);
        return showroomName != null ? showroomName : "";
    }

}


