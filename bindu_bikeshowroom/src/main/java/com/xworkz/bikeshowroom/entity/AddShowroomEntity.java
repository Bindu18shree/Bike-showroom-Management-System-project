package com.xworkz.bikeshowroom.entity;

import lombok.Data;
import lombok.ToString;

import javax.persistence.*;
import java.util.List;

@Data
@Entity
@Table(name = "showrooms_list")
@NamedQuery(name = "countByBranch", query = "select count(s.branch) from AddShowroomEntity s where s.branch = :branch")
@NamedQuery(name = "countByContactNumber", query = "select count(s.contactNumber) from AddShowroomEntity s where s.contactNumber = :contactNumber")
@NamedQuery(name = "getAllShowrooms", query = "select entity from AddShowroomEntity entity")
@NamedQuery(name = "findByShowroomId", query = "select b from  AddShowroomEntity b where b.id = :showroomId")
@NamedQuery(name = "countByBikeInShowroom", query = "select count(b) from AddShowroomEntity s join s.bikes b where b.bikeName = :bikeName")
@NamedQuery(name = "getShowroomsWithLessThanFiveBikes", query = "select s from AddShowroomEntity s where size(s.bikes) < 5")
@NamedQuery(name = "totalNoOfShowrooms", query = "select count(b) from AddShowroomEntity b")

public class AddShowroomEntity{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;
    @Column(name = "showroom_name")
    private String showRoomName;
    @Column(name = "pincode")
    private Integer pincode;
    @Column(name = "branch")
    private String branch;
    @Column(name = "city")
    private String city;
    @Column(name = "contact_number")
    private Long contactNumber;
    @Column(name = "image")
    private String image;
    @OneToMany(mappedBy = "showroom", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @ToString.Exclude
    private List<AddBikeEntity> bikes;

}
