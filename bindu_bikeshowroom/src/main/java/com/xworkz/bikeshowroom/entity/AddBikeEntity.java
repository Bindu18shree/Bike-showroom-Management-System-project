package com.xworkz.bikeshowroom.entity;

import lombok.Data;
import lombok.ToString;

import javax.persistence.*;
import java.util.List;

@Data
@Entity
@Table(name = "bikes_list")
@NamedQuery(name = "countByBike", query = "select count(s.bikeName) from AddBikeEntity s where s.bikeName = :bikeName")
@NamedQuery(name = "getAllBikes", query = "select entity from AddBikeEntity entity")
@NamedQuery(name = "findByBikeId", query = "select b from  AddBikeEntity b where b.id = :bikeId")
@NamedQuery(name = "updateAssignedBikes", query = "update AddBikeEntity b set b.showroom = :showroom where b.id = :bikeId")
@NamedQuery(name = "getUnassignedBikes", query = "select b from AddBikeEntity b where b.showroom is null")
@NamedQuery(name = "getShowroomNameByBikeId", query = "select b.showroom.branch from AddBikeEntity b where b.bikeName = :bikeName")
@NamedQuery(name = "totalNoOfBikes", query = "select count(b) from AddBikeEntity b")
@NamedQuery(name = "getBikesByShowroomId", query = "select b from AddBikeEntity b where b.showroom.id = :showroomId")
public class AddBikeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;
    @Column(name = "bike_name")
    private String bikeName;
    @Column(name = "engine_capacity_cc")
    private Double engineCapacity;
    @Column(name = "mileage_kmpl")
    private Integer mileage;
    @Column(name = "kerb_weight_kg")
    private Integer kerbWeight;
    @Column(name = "fuel_tank_capacity_litres")
    private Integer fuelTankCapacity;
    @Column(name = "price")
    private Double price;
    @ElementCollection(fetch = FetchType.EAGER)
    @Column(name = "bike_images")
    private List<String> bikeImages;
    @ManyToOne
    @JoinColumn(name = "showroom_id")
    @ToString.Exclude
    private AddShowroomEntity showroom;

}
