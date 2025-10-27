package com.xworkz.bikeshowroom.controller;

import com.xworkz.bikeshowroom.dto.AddBikeDto;
import com.xworkz.bikeshowroom.dto.AddShowroomDto;
import com.xworkz.bikeshowroom.dto.AdminDto;
import com.xworkz.bikeshowroom.service.BikeShowRoomService;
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
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/")
@Slf4j
public class AdminController {


    @Autowired
    BikeShowRoomService showRoomService;


    String otp = null;

    @RequestMapping("admin")
    public String admin(@RequestParam String email, Model model) {

        otp = showRoomService.generateOtp(email);
        Long isEmailExists = showRoomService.isEmailExists(email);

        if (isEmailExists != 1) {
            model.addAttribute("emailNotExist", "Email does not exist");
            return "Admin";
        } else {
            model.addAttribute("successMail", email);
            model.addAttribute("successMsg", "OTP is sent to your email");
            return "Otp";
        }
    }

    @RequestMapping("otp")
    public String validateOtp(AdminDto adminDto, Model model) {

        if (adminDto.getOtp().equals(otp)) {
            showRoomService.admin(adminDto);
            model.addAttribute("emailId", adminDto.getEmail());
            model.addAttribute("success", "You have successfully signed in");
            Long totalNumberOfBikes = showRoomService.totalNumberOfBikes();
            model.addAttribute("totalBikes", totalNumberOfBikes);
            log.info("total bikes : " +totalNumberOfBikes);
            Long totalNumberOfShowrooms = showRoomService.totalNumberOfShowrooms();
            model.addAttribute("totalShowrooms", totalNumberOfShowrooms);
            log.info("total showrooms : " +totalNumberOfBikes);
            Long toalNumberOfUsers = showRoomService.totalNumberOfUsers();
            model.addAttribute("totalUsers", toalNumberOfUsers);
            log.info("total users : " +totalNumberOfBikes);
            return "AdminResponse";
        } else {
            model.addAttribute("successMail", adminDto.getEmail());
            model.addAttribute("otpInvalid", "Invalid OTP : OTP does not match");
            return "Otp";
        }
    }

    @RequestMapping("resendOtp")
    public String resendOtp(@RequestParam String email, Model model) {

        System.out.println("email received in resend otp : " + email);

        otp = showRoomService.generateOtp(email);
        Long totalNumberOfBikes = showRoomService.totalNumberOfBikes();
        model.addAttribute("totalBikes", totalNumberOfBikes);
        Long totalNumberOfShowrooms = showRoomService.totalNumberOfShowrooms();
        model.addAttribute("totalShowrooms", totalNumberOfShowrooms);
        Long toalNumberOfUsers = showRoomService.totalNumberOfUsers();
        model.addAttribute("totalUsers", toalNumberOfUsers);
        model.addAttribute("successMail", email);
        model.addAttribute("resent", "Reset Otp sent to your email");
        return "Otp";
    }

    @GetMapping("adminPage")
    public String adminPage() {
        return "Admin";
    }

    @GetMapping("addLocationPage")
    public String addLocationPage() {
        return "AddLocation";
    }

    @GetMapping("AddBikePage")
    public String addBikePage() {
        return "AddBike";
    }

    @RequestMapping("addShowroom")
    public String addShowroom(@ModelAttribute MultipartFile multipartFile, AddShowroomDto addShowroomDto, Model model) throws IOException {

        byte[] bytes = multipartFile.getBytes();
        System.err.println("filName==" + multipartFile.getBytes());
        System.err.println("filName==" + multipartFile.getOriginalFilename());
        Path path = Paths.get("C:\\commons\\" + addShowroomDto.getBranch() + System.currentTimeMillis() + ".jpg");
        Files.write(path, bytes);
        String filName = path.getFileName().toString();
        System.err.println("filName after getting==" + filName);
        addShowroomDto.setImage(filName);

        Long isBranchExists = showRoomService.isBranchExists(addShowroomDto.getBranch());
        Long isContactNumberExists = showRoomService.isContactNumberExists(addShowroomDto.getContactNumber());

        if (isBranchExists > 0) {
            model.addAttribute("branchExists", "Branch already exists");
            return "AddLocation";
        } else if (isContactNumberExists > 0) {
            model.addAttribute("contactExists", "Contact Number already exists");
            return "AddLocation";
        } else {
            showRoomService.addShowrooms(addShowroomDto);
            model.addAttribute("locationPic", addShowroomDto.getImage());
            model.addAttribute("saved", "Showroom details has been added successfully");
            return "AddLocation";
        }
    }

    @RequestMapping("addBike")
    public String addBikes(@RequestParam("files") MultipartFile[] files, @ModelAttribute AddBikeDto addBikeDto, Model model) throws IOException {

        List<String> images = new ArrayList<>();
        for (MultipartFile file : files) {
            String fileName = saveBikeImages(file);
            if (fileName != null) {
                images.add(fileName);
            }
        }
        addBikeDto.setBikeImages(images);

        Long isBikeExists = showRoomService.isBikeExists(addBikeDto.getBikeName());

        if (isBikeExists > 0) {
            model.addAttribute("bikeExistsAlready", "Bike already exists");
            return "AddBike";
        } else {
            showRoomService.addBikes(addBikeDto);
            model.addAttribute("saved", "Bike details has been added successfully");
            return "AddBike";
        }


    }

    private String saveBikeImages(MultipartFile multipartFile) {

        String fileName = System.currentTimeMillis() + multipartFile.getOriginalFilename();
        try {
            byte[] bytes = multipartFile.getBytes();
            Path path = Paths.get("C:\\commons\\" + fileName);
            Files.write(path, bytes);

        } catch (IOException e) {
            log.info(e.getMessage());
        }
        return fileName;
    }

    @GetMapping("getShowrooms")
    public String getShowrooms(Model model) {

        List<AddShowroomDto> showroomDtos = showRoomService.getShowrooms();
        model.addAttribute("showrooms", showroomDtos);
        System.out.println("Fetched showrooms :" + showroomDtos);
        return "AssignBikeToShowroom";

    }

    @GetMapping("getBikes")
    public String getAllBikes(Model model) {

        List<AddBikeDto> bikeDto = showRoomService.getUnassignedBikes();
        model.addAttribute("bikes", bikeDto);
        return "AssignBikes";

    }

    @GetMapping("getLocation")
    public String getLocationList(Model model) {

        List<AddShowroomDto> showroomDtos = showRoomService.getShowrooms();
        model.addAttribute("LocationList", showroomDtos);
        return "LocateUs";
    }

    @GetMapping("getLocationAfterLogin")
    public String locationListForAdmin(Model model) {

        List<AddShowroomDto> showroomDtos = showRoomService.getShowrooms();
        model.addAttribute("LocationListAfterLogin", showroomDtos);
        return "LocationListAfterLogin";
    }



    @GetMapping("downloadLocationImage")
    public void download(HttpServletResponse response, @RequestParam String fileName) throws IOException {
        response.setContentType("image/jpg");
        File file = new File("C:\\commons\\" + fileName);
        InputStream in = new BufferedInputStream(new FileInputStream(file));
        ServletOutputStream out = response.getOutputStream();
        IOUtils.copy(in, out);
        response.flushBuffer();
    }


    @GetMapping("assignBikeForm")
    public String assignBikeForm(@RequestParam int bikeId, Model model) {

        AddBikeDto bike = showRoomService.getBikeById(bikeId);
        List<AddShowroomDto> showroomDtos = showRoomService.getShowrooms();
        List<AddShowroomDto> showroomDtos1 = showRoomService.getShowroomsWithLessThanFiveBikes();
        model.addAttribute("showroomsWithUnassignedBike", showroomDtos1);
        model.addAttribute("bike", bike);
        model.addAttribute("showrooms", showroomDtos);

        return "AssignBikeToShowroom";
    }

    @RequestMapping("assignBike")
    public String assignBikeToShowroom(@RequestParam int bikeId,
                                       @RequestParam int showroomId,
                                       Model model) {
        boolean isAssigned = showRoomService.assignBikeToShowroom(bikeId, showroomId);

        if (isAssigned) {
            model.addAttribute("message", "Bike successfully assigned to showroom!");
        } else {
            model.addAttribute("error", "Failed to assign bike. Please try again.");
        }

        return "AssignBikeToShowroom";
    }

    @GetMapping("indexPage")
    public String indexPage() {
        return "index";
    }

    @GetMapping("adminResponsePage")
    public String adminResponsePage(Model model){
        Long totalNumberOfBikes = showRoomService.totalNumberOfBikes();
        model.addAttribute("totalBikes", totalNumberOfBikes);
        Long totalNumberOfShowrooms = showRoomService.totalNumberOfShowrooms();
        model.addAttribute("totalShowrooms", totalNumberOfShowrooms);
        Long toalNumberOfUsers = showRoomService.totalNumberOfUsers();
        model.addAttribute("totalUsers", toalNumberOfUsers);
        return "AdminResponse";
    }

    @GetMapping("motorcyclePage")
    public String motorcyclePage(Model model) {
        List<AddBikeDto> bikeDtoList = showRoomService.getAllBikes();
        model.addAttribute("bikesList", bikeDtoList);
        log.info("bikes List : " + bikeDtoList);
        return "Motorcycles";
    }

    @GetMapping("motorcycleAfterAdminLogin")
    public String motorcycleAfterAdminLogin(Model model){

        List<AddBikeDto> bikeDtoList = showRoomService.getAllBikes();
        model.addAttribute("bikesListForAdmin", bikeDtoList);
        log.info("bikes List for admin : " + bikeDtoList);
        return "MotorCyclesAfterLogin";
    }
}

