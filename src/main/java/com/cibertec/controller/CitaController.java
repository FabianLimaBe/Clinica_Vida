package com.cibertec.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import com.cibertec.model.Cita;
import com.cibertec.service.CitaService;
import com.cibertec.service.PacienteService;
import com.cibertec.service.MedicoService;

@Controller
public class CitaController {
    
    private final CitaService citaService;
    private final PacienteService pacienteService;
    private final MedicoService medicoService;
    
    public CitaController(CitaService citaService, 
                         PacienteService pacienteService,
                         MedicoService medicoService) {
        this.citaService = citaService;
        this.pacienteService = pacienteService;
        this.medicoService = medicoService;
    }
    
 
    @GetMapping("/")
    public String inicio() {
        return "redirect:/citas/listar";
    }
    
 
    @GetMapping("/citas/listar")
    public String listarCitas(Model model) {
        model.addAttribute("citas", citaService.listarTodas());
        return "listar-citas";
    }
    
 
    @GetMapping("/citas/nueva")
    public String nuevaCita(Model model) {
        model.addAttribute("cita", new Cita());
        model.addAttribute("pacientes", pacienteService.listarTodos());
        model.addAttribute("medicos", medicoService.listarTodos());
        return "nueva-cita";
    }
    
 
    @PostMapping("/citas/guardar")
    public String guardarCita(Cita cita, Model model) {
        try {
            citaService.guardar(cita);
            return "redirect:/citas/listar";
        } catch (Exception e) {
            model.addAttribute("mensajeError", "Error al guardar la cita");
            model.addAttribute("pacientes", pacienteService.listarTodos());
            model.addAttribute("medicos", medicoService.listarTodos());
            return "nueva-cita";
        }
    }

    @GetMapping("/citas/editar/{id}")
    public String editarCita(@PathVariable int id, Model model) {
        Cita cita = citaService.buscarPorId(id);
        model.addAttribute("cita", cita);
        model.addAttribute("pacientes", pacienteService.listarTodos());
        model.addAttribute("medicos", medicoService.listarTodos());
        return "editar-cita";
    }
    

    @PostMapping("/citas/actualizar")
    public String actualizarCita(Cita cita, Model model) {
        try {
            citaService.actualizar(cita);
            return "redirect:/citas/listar";
        } catch (Exception e) {
            model.addAttribute("mensajeError", "Error al actualizar la cita");
            model.addAttribute("pacientes", pacienteService.listarTodos());
            model.addAttribute("medicos", medicoService.listarTodos());
            return "editar-cita";
        }
    }
    

    @GetMapping("/citas/eliminar/{id}")
    public String eliminarCita(@PathVariable int id) {
        try {
            citaService.eliminar(id);
        } catch (Exception e) {
           
        }
        return "redirect:/citas/listar";
    }
}