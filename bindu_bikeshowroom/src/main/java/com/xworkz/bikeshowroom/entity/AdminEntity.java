package com.xworkz.bikeshowroom.entity;

import lombok.*;

import javax.persistence.*;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@ToString
@Entity
@Table(name = "admin_table")
@NamedQuery(name = "countByEmail", query = "select count(s.email) from AdminEntity s where s.email = :email")
@NamedQuery(name = "updateByEmail", query = "update AdminEntity a set a.createdBy =:createdBy, a.createdDate =:createdDate where a.email=:email")
public class AdminEntity extends AbstractAuditEntity{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;
    @Column(name = "email")
    private String email;

}
