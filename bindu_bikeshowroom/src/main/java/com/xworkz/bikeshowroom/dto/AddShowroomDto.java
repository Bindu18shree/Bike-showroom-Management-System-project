package com.xworkz.bikeshowroom.dto;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@ToString
public class AddShowroomDto {

    private Integer id;
    private String showRoomName;
    private Integer pincode;
    private String branch;
    private String city;
    private Long contactNumber;
    private String image;
}
