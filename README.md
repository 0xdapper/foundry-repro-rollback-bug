Essentially, i think its when i run test with a specific block, then rollback, and if in that block
the linked library address doesn't exist it doesn't work.

But, without rollback even with the library not existing it still doesn't crash. So, I think this
is probably something that should be fixed.

```bash
$ forge test -vvv --fork-block-number 363894280 --fork-url arbitrum                             on  main +213 -66 0 4 7 1 0 took 6s at 21:55:39
[⠊] Compiling...
[⠰] Compiling 21 files with Solc 0.8.30
[⠔] Solc 0.8.30 finished in 325.67ms
Compiler run successful with warnings:
Warning (2018): Function state mutability can be restricted to pure
 --> src/Counter.sol:6:5:
  |
6 |     function dummy() external returns (uint) {
  |     ^ (Relevant source part starts here and spans across multiple lines).

The application panicked (crashed).
Message:  slice index starts at 5 but ends at 2
Location: /rustc/6b00bc3880198600130e1cf62b8f8a93494488cc/library/alloc/src/vec/mod.rs:2646

This is a bug. Consider reporting it at https://github.com/foundry-rs/foundry

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                                ⋮ 7 frames hidden ⋮
   8: core::slice::index::slice_index_order_fail::do_panic::runtime::hfc089304f84e3e4f
      at <unknown source file>:<unknown line>
   9: core::slice::index::slice_index_order_fail::h262318a3b4cad0da
      at <unknown source file>:<unknown line>
  10: revm_context::journal::inner::JournalInner<ENTRY>::checkpoint_revert::h316bc3d849eacb45
      at <unknown source file>:<unknown line>
  11: revm_handler::frame::EthFrame::process_next_action::h7d534e44e0831ed3
      at <unknown source file>:<unknown line>
  12: <foundry_evm_core::evm::FoundryEvm<I> as alloy_evm::evm::Evm>::transact_raw::h39ea3d17d7390ce9
      at <unknown source file>:<unknown line>
  13: foundry_evm::executors::Executor::transact_with_env::h0136f21d53da9098
      at <unknown source file>:<unknown line>
  14: foundry_evm::executors::Executor::setup::hf450b496e7ac8a7c
      at <unknown source file>:<unknown line>
  15: forge::runner::ContractRunner::run_tests::hbb603db9436c19ac
      at <unknown source file>:<unknown line>
  16: forge::multi_runner::MultiContractRunner::run_test_suite::h129453cd8c121197
      at <unknown source file>:<unknown line>
  17: rayon::iter::plumbing::bridge_producer_consumer::helper::hb4a9c1a55a4f3380
      at <unknown source file>:<unknown line>
  18: forge::multi_runner::MultiContractRunner::test::h651d020a414dc964
      at <unknown source file>:<unknown line>
  19: tokio::runtime::task::raw::poll::h00470ef14b399319
      at <unknown source file>:<unknown line>
  20: std::sys::backtrace::__rust_begin_short_backtrace::h7f53d53b8358a8a1
      at <unknown source file>:<unknown line>
  21: core::ops::function::FnOnce::call_once{{vtable.shim}}::hdf48ba9eb1133995
      at <unknown source file>:<unknown line>
  22: std::sys::pal::unix::thread::Thread::new::thread_start::h1822d22fde68314f
      at <unknown source file>:<unknown line>
  23: start_thread<unknown>
      at <unknown source file>:<unknown line>
  24: __clone3<unknown>
      at <unknown source file>:<unknown line>

Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.
Run with RUST_BACKTRACE=full to include source snippets.
zsh: abort (core dumped)  forge test -vvv --fork-block-number 363894280 --fork-url arbitrum
```
