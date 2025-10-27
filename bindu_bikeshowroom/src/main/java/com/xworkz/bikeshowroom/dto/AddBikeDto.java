package com.xworkz.bikeshowroom.dto;

import lombok.*;

import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@ToString
public class AddBikeDto {

    private Integer id;
    private String bikeName;
    private Double engineCapacity;
    private Integer mileage;
    private Integer kerbWeight;
    private Integer fuelTankCapacity;
    private Double price;
    private List<String> bikeImages;
    private Integer showroomId;

}
