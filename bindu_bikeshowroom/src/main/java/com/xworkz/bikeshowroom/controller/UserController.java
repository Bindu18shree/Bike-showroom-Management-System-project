package com.xworkz.bikeshowroom.controller;

import com.xworkz.bikeshowroom.dto.AddBikeDto;
import com.xworkz.bikeshowroom.dto.AddShowroomDto;
import com.xworkz.bikeshowroom.dto.RescheduleDto;
import com.xworkz.bikeshowroom.dto.UserRegisterDto;
import com.xworkz.bikeshowroom.entity.UserRegisterEntity;
import com.xworkz.bikeshowroom.service.BikeShowRoomService;
import lombok.Getter;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.io.IOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import javax.jws.WebParam;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.xml.bind.SchemaOutputResolver;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Controller
@RequestMapping("/")
@Slf4j
public class UserController {

    @Autowired
    BikeShowRoomService showRoomService;

    @GetMapping("user")
    public String registerUser(Model model) {

        List<AddBikeDto> bikeDto = showRoomService.getAllBikes();
        model.addAttribute("bikesList", bikeDto);
        return "UserRegister";
    }

    @RequestMapping("registerUser")
    public String userRegistration(UserRegisterDto userRegisterDto, Model model) {

        Long isContactExists = showRoomService.isUserContactExists(userRegisterDto.getPhoneNumber());
        Long isUserEmailExists = showRoomService.isUserEmailExists(userRegisterDto.getEmail());
        boolean isSaved = showRoomService.validateUserAndSave(userRegisterDto);

        if (isContactExists > 0) {
            model.addAttribute("userContactExists", "Contact number already exists");
            return "UserRegister";
        }
        if (isUserEmailExists > 0) {
            model.addAttribute("userEmailExists", "User email already exists");
            return "UserRegister";
        } else if (!isSaved) {
            model.addAttribute("userNotSaved", "User not registered");
            return "UserRegister";
        } else {
            List<AddBikeDto> bikeDto = showRoomService.getAllBikes();
            model.addAttribute("bikesList", bikeDto);
            model.addAttribute("msg", "Hey");
            model.addAttribute("userRegisteredName", userRegisterDto.getName());
            model.addAttribute("userSaved", "! Your test ride is scheduled");
            return "UserRegister";
        }
    }

    @RequestMapping("followUp")
    public String getAllRegisteredUsers(Model model) {

        List<UserRegisterDto> userRegisterDtos = showRoomService.getAllRegisteredUsers();
        model.addAttribute("usersList", userRegisterDtos);
        return "ListOfRegisteredUsers";

    }

    @GetMapping("reschedule")
    public String reschedulePage(@RequestParam("id") Integer id, Model model) {
        model.addAttribute("userId", id);
        return "RescheduleTestDrive";
    }

    @RequestMapping("rescheduleTestDrive")
    public String rescheduleTestDrive(RescheduleDto rescheduleDto, Model model) {

        boolean isUpdated = showRoomService.updateUserForReschedule(rescheduleDto);

        if (isUpdated) {
            model.addAttribute("msg", "Rescheduled Successfully!");
        } else {
            model.addAttribute("userNotSaved", "Failed to Reschedule!");
        }
        return "RescheduleResponse";

    }

    @GetMapping("rescheduleRecords")
    public String rescheduledRecords(Model model) {
        List<RescheduleDto> rescheduleDtos = showRoomService.getRescheduledRecords();
        model.addAttribute("rescheduledUsers", rescheduleDtos);
        return "RescheduledRecords";
    }

    @GetMapping("userSignInPage")
    public String userSignInPage() {
        return "UserSignIn";
    }

    @RequestMapping("userSignInPage")
    public String userSignIn(UserRegisterDto userRegisterDto, Model model, HttpServletRequest request) {

        String userSignInValidation = showRoomService.validateUserSignIn(userRegisterDto);
        Long userEmailExistCheck = showRoomService.isUserEmailExists(userRegisterDto.getEmail());
        if (userEmailExistCheck == 0) {
            model.addAttribute("userDoesNotExists", "Email does not exist");
            return "UserSignIn";
        }
        switch (userSignInValidation) {
            case "Set  user password":
                boolean isSet = showRoomService.setUserPassword(userRegisterDto);
                model.addAttribute("userEmail", userRegisterDto.getEmail());
                if (isSet) {
                    return "SetUserPassword";
                } else {
                    model.addAttribute("mailId", userRegisterDto.getEmail());
                    model.addAttribute("invalidData", "Invalid email or password");
                }
                return "UserSignIn";

            case "UnlockedAccount":
                model.addAttribute("AccountUnlocked", "Your account is unlocked, you can try signing-in..");
                return "UserSignIn";
            case "Locked":
                LocalDateTime unlockTime = showRoomService.getUnlockTime(userRegisterDto.getEmail());
                if (unlockTime != null) {
                    DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                    model.addAttribute("unLockTime", unlockTime.format(timeFormatter));
                    model.addAttribute("msg", "Your account is locked due to multiple failed login attempts. Try again after");
                }
                return "UserSignIn";

            case "user not found":
                model.addAttribute("userNotFound", "Email id does not exist");
                return "UserSignIn";
            case "Invalid password":
                model.addAttribute("invalidData", "Invalid password");
                model.addAttribute("email", userRegisterDto.getEmail());
                return "UserSignIn";

            case "success":
                UserRegisterEntity entity = showRoomService.getUserByEmail(userRegisterDto.getEmail());
                model.addAttribute("email", userRegisterDto.getEmail());
                model.addAttribute("userName", entity.getName());
                request.getSession().setAttribute("email", userRegisterDto.getEmail());
                request.getSession().setAttribute("pic", entity.getProfileImage());
                request.getSession().setAttribute("userName", entity.getName());

                return "UserSignInResponse";
            default:
                return "UserSignIn";
        }

    }

    @GetMapping("passwordForgot")
    public String forgotPasswordPage() {
        return "ForgotPasswordPage";
    }

    @RequestMapping("forgotPassword")
    public String setUserPasswordPage(@RequestParam String email, Model model) {

        Long isEmailExists = showRoomService.isUserEmailExists(email);

        if (isEmailExists != 1) {
            model.addAttribute("emailNotExist", "Email does not exist");
            return "ForgotPasswordPage";
        } else {
            model.addAttribute("userEmail", email);
            model.addAttribute("successMsg", "Set your new password here..!");
            return "SetUserPassword";
        }

    }

    @RequestMapping("setUserPassword")
    public String setNewUserPassword(UserRegisterDto userRegisterDto, Model model) {

        System.out.println("New Password: " + userRegisterDto.getPassword());
        model.addAttribute("userEmail", userRegisterDto.getEmail());
        boolean isUpdated = showRoomService.updateUserPassword(userRegisterDto);

        if (isUpdated) {
            model.addAttribute("userEmail", userRegisterDto.getEmail());
            model.addAttribute("passwordUpdated", "your password is set successfully..!Please sign-in using your password.");
            return "UserSignIn";
        } else {
            model.addAttribute("userEmail", userRegisterDto.getEmail());
            model.addAttribute("notUpdated", "Password is not updated.");
            return "SetUserPassword";
        }
    }

    @RequestMapping("getByUserEmail")
    public String getUserByEmail(@RequestParam("userEmail") String email, Model model) {

        UserRegisterEntity sign = showRoomService.getUserByEmail(email);
        model.addAttribute("userDetails", sign);
        model.addAttribute("pic", sign.getProfileImage());
        System.out.println("All users : " + sign);
        return "UserProfile";
    }

    @RequestMapping("myProfilePage")
    public String updateByEmail(@ModelAttribute UserRegisterDto userRegisterDto, MultipartFile multipartFile, Model model, HttpServletRequest request) throws IOException {

        byte[] bytes = multipartFile.getBytes();
        System.err.println("filName==" + multipartFile.getBytes());
        System.err.println("filName==" + multipartFile.getOriginalFilename());
        Path path = Paths.get("C:\\commons\\" + userRegisterDto.getName() + System.currentTimeMillis() + ".jpg");
        Files.write(path, bytes);
        String filName = path.getFileName().toString();
        System.err.println("filName after getting==" + filName);
        userRegisterDto.setProfileImage(filName);
        boolean isUserUpdated = showRoomService.updateUser(userRegisterDto);
        if (isUserUpdated) {
            model.addAttribute("email", userRegisterDto.getEmail());
            model.addAttribute("pic", userRegisterDto.getProfileImage());
//            model.addAttribute("userName", userRegisterDto.getName());
            model.addAttribute("updated", "Your details updated successfully...!");
            return "UserSignInResponse";
        } else {
            model.addAttribute("updateFailed", "Invalid fields, Data has not been updated");
            return "UserProfile";
        }
    }

    @GetMapping("downloadUserProfileImage")
    public void download(HttpServletResponse response, @RequestParam String fileName) throws IOException {
        response.setContentType("image/jpg");
        File file = new File("C:\\commons\\" + fileName);
        InputStream in = new BufferedInputStream(new FileInputStream(file));
        ServletOutputStream out = response.getOutputStream();
        IOUtils.copy(in, out);
        response.flushBuffer();
    }

    @GetMapping("exploreShowroom")
    public String getLocationList(Model model) {

        List<AddShowroomDto> showroomDtos = showRoomService.getShowrooms();
        model.addAttribute("LocationList", showroomDtos);
        return "ExploreShowroomForUsers";
    }

    @GetMapping("getBikesByShowroomId")
    public String getBikesByShowroomId(@RequestParam int showroomId, Model model) {

        List<AddBikeDto> bikeDto = showRoomService.getBikesByShowroomId(showroomId);
        model.addAttribute("bikesList", bikeDto);
        System.out.println("Bikes images : " + bikeDto);
        return "BikesOfParticularShowroom";

    }

    @GetMapping("signInResponse")
    public String signInResponsePage(Model model, UserRegisterDto userRegisterDto) {
        return "UserSignInResponse";
    }

    @GetMapping("rescheduleUserTestDrive")
    public String userReschedule(UserRegisterDto userRegisterDto, Model model) {

        UserRegisterEntity sign = showRoomService.getUserByEmail(userRegisterDto.getEmail());
        model.addAttribute("userDetails", sign);
        List<AddBikeDto> bikeDto = showRoomService.getAllBikes();
        model.addAttribute("bikesList", bikeDto);
        return "UserRescheduleForTestDrive";

    }

    @RequestMapping("userReschedule")
    public String userRescheduleTestDrive(UserRegisterDto userRegisterDto, Model model){

        System.out.println("User reeschdule details : "+userRegisterDto);

    boolean isUpdated = showRoomService.updateUserReschedule(userRegisterDto);

    if (isUpdated){
        model.addAttribute("updatedReschedule","Your Test drive is rescheduled...!");
        List<AddBikeDto> bikeDto = showRoomService.getAllBikes();
        model.addAttribute("bikesList", bikeDto);
        return "UserRescheduleForTestDrive";
    }else {
        model.addAttribute("notUpdatedReschedule","Failed in rescheduling your test drive");
        return "UserRescheduleForTestDrive";
    }

    }

}
