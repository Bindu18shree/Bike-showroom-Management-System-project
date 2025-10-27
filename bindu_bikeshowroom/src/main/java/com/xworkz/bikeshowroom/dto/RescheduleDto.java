package com.xworkz.bikeshowroom.dto;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@ToString
public class RescheduleDto {

    private Integer id;
    private String reason;
    private String scheduleDate;
    private String scheduleTime;
    private String registeredUserName;
}
