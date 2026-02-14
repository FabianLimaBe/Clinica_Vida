package com.cibertec.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.cibertec.model.Medico;
import com.cibertec.repository.MedicoRepository;

@Service
public class MedicoService {
    
    private final MedicoRepository medicoRepository;
    
    public MedicoService(MedicoRepository medicoRepository) {
        this.medicoRepository = medicoRepository;
    }
    

    public List<Medico> listarTodos() {
        return medicoRepository.findAll();
    }
    
   
    public Medico buscarPorId(int id) {
        return medicoRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Médico no encontrado"));
    }
    

    public void guardar(Medico medico) {
        medicoRepository.save(medico);
    }
    
 
    public void actualizar(Medico medico) {
        medicoRepository.save(medico);
    }
    

    public void eliminar(int id) {
        medicoRepository.deleteById(id);
    }
}