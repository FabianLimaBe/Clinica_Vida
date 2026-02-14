package com.cibertec.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.cibertec.model.Paciente;
import com.cibertec.repository.PacienteRepository;

@Service
public class PacienteService {
    
    private final PacienteRepository pacienteRepository;
    
    public PacienteService(PacienteRepository pacienteRepository) {
        this.pacienteRepository = pacienteRepository;
    }
    

    public List<Paciente> listarTodos() {
        return pacienteRepository.findAll();
    }
    
 
    public Paciente buscarPorId(int id) {
        return pacienteRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Paciente no encontrado"));
    }
    
 
    public void guardar(Paciente paciente) {
        pacienteRepository.save(paciente);
    }
    

    public void actualizar(Paciente paciente) {
        pacienteRepository.save(paciente);
    }
    
 
    public void eliminar(int id) {
        pacienteRepository.deleteById(id);
    }
}