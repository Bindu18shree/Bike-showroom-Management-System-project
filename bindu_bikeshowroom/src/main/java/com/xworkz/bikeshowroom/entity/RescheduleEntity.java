package com.xworkz.bikeshowroom.entity;

import lombok.Data;

import javax.persistence.*;

@Data
@Entity
@Table(name = "Users_Rescheduled_List")
@NamedQuery(name = "getRescheduledRecords", query = "select entity from RescheduleEntity entity")

public class RescheduleEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;
    @Column(name = "reason_for_reschedule")
    private String reason;
    @Column(name = "reschedule_date")
    private String scheduleDate;
    @Column(name = "reschedule_time")
    private String scheduleTime;
    @Column(name = "registered_user_name")
    private String registeredUserName;

}
