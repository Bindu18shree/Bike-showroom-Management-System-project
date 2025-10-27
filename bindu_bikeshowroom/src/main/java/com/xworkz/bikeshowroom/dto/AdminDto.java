package com.xworkz.bikeshowroom.dto;

import lombok.*;

import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.Size;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@ToString
public class AdminDto {

    private Integer id;
    @Email(message = "Invalid email format")
    @NotBlank(message = "Email is required")
    @Size(min = 6, max = 30, message = "Email must contain min of 6 characters and max 30")
    private String email;
    @NotBlank(message = "Please enter the otp")
    private String otp;
}
