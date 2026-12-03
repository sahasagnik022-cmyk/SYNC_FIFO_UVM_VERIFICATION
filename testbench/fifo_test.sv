class fifo_test extends uvm_test;
    `uvm_component_utils(fifo_test)
    fifo_env env;
    fifo_virtual_seq v_seq;

    function new(string name="fifo_test",uvm_component parent=null);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = fifo_env::type_id::create("env", this);
    endfunction
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        uvm_top.print_topology();
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        `uvm_info("TEST", "Starting Test Run Phase", UVM_LOW)
        v_seq = fifo_virtual_seq::type_id::create("vseq");
        v_seq.start(env.v_seqr);
        #50ns;
        `uvm_info("TEST", "Ending Test Run Phase", UVM_LOW)
        phase.drop_objection(this);
    endtask
endclass
