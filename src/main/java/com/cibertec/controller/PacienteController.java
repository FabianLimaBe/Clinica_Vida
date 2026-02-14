package com.cibertec.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import com.cibertec.model.Paciente;
import com.cibertec.service.PacienteService;

@Controller
public class PacienteController {
    
    private final PacienteService pacienteService;
    
    public PacienteController(PacienteService pacienteService) {
        this.pacienteService = pacienteService;
    }
    @GetMapping("/pacientes/nuevo")
    public String nuevoPaciente(Model model) {
        model.addAttribute("paciente", new Paciente());
        return "nuevo-paciente";
    }

    @PostMapping("/pacientes/guardar")
    public String guardarPaciente(Paciente paciente) {
        pacienteService.guardar(paciente);
        return "redirect:/citas/nueva";
    }
}