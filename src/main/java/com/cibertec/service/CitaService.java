package com.cibertec.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.cibertec.model.Cita;
import com.cibertec.repository.CitaRepository;

@Service
public class CitaService {
    
    private final CitaRepository citaRepository;
    
    public CitaService(CitaRepository citaRepository) {
        this.citaRepository = citaRepository;
    }
    

    public List<Cita> listarTodas() {
        return citaRepository.findAll();
    }
    

    public Cita buscarPorId(int id) {
        return citaRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Cita no encontrada"));
    }
    
  
    public void guardar(Cita cita) {
        citaRepository.save(cita);
    }

    public void actualizar(Cita cita) {
        citaRepository.save(cita);
    }

    public void eliminar(int id) {
        citaRepository.deleteById(id);
    }
}