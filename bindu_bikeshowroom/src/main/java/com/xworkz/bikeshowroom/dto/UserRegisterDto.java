package com.xworkz.bikeshowroom.dto;

import lombok.*;

import java.time.LocalDate;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@ToString
public class UserRegisterDto {

    private Integer id;
    private String name;
    private Long phoneNumber;
    private String email;
    private String dateOfBirth;
    private String dlNumber;
    private String address;
    private String bike;
    private String showroom;
    private String scheduleRide;
    private String scheduleDate;
    private String scheduleTime;
    private String reason;
    private String password;
    private String confirmPassword;
    private String profileImage;


}
