package com.cibertec.model;

import jakarta.persistence.*;

@Entity
@Table(name = "tb_medicos")
public class Medico {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_medico")
    private Integer idMedico;
    
    @Column(name = "nombres")
    private String nombres;
    
    @Column(name = "especialidad")
    private String especialidad;
    
    
    public Medico() {
    }
    
 
    public Integer getIdMedico() {
        return idMedico;
    }
    
    public void setIdMedico(Integer idMedico) {
        this.idMedico = idMedico;
    }
    
    public String getNombres() {
        return nombres;
    }
    
    public void setNombres(String nombres) {
        this.nombres = nombres;
    }
    
    public String getEspecialidad() {
        return especialidad;
    }
    
    public void setEspecialidad(String especialidad) {
        this.especialidad = especialidad;
    }
}