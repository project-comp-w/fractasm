  (func (;22;) (type 11) (param i32 i32 f64 f64 f64 f64 i32) (result i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 2
    local.set 18
    local.get 4
    local.set 19
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 12
        local.get 1
        local.tee 14
        i32.mul
        i32.const 2
        i32.shl
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 8
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 0
            br 1 (;@3;)
          end
          i32.const 1
          local.set 7
          block  ;; label = @4
            local.get 8
            call 1
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 4
            i32.sub
            i32.load8_u
            i32.const 3
            i32.and
            i32.eqz
            local.get 8
            i32.eqz
            i32.or
            br_if 0 (;@4;)
            local.get 0
            i32.const 0
            local.get 8
            memory.fill
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 14
        i32.eqz
        local.get 12
        i32.eqz
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 19
          f64.sub
          local.get 14
          f64.convert_i32_u
          f64.div
          local.set 22
          local.get 3
          local.get 18
          f64.sub
          local.get 12
          f64.convert_i32_u
          f64.div
          local.set 23
          loop  ;; label = @4
            local.get 19
            local.get 22
            local.get 11
            f64.convert_i32_u
            f64.mul
            f64.add
            local.tee 16
            local.get 16
            f64.const 0x1p-2 (;=0.25;)
            f64.mul
            f64.mul
            local.set 24
            local.get 11
            local.get 12
            i32.mul
            local.set 15
            local.get 11
            i32.const 1
            i32.add
            local.set 11
            local.get 16
            local.get 16
            f64.mul
            local.set 20
            i32.const 0
            local.set 13
            loop  ;; label = @5
              local.get 13
              local.get 15
              i32.add
              i32.const 2
              i32.shl
              local.set 9
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block (result f64)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 24
                        local.get 20
                        local.get 18
                        local.get 23
                        local.get 13
                        f64.convert_i32_u
                        f64.mul
                        f64.add
                        local.tee 21
                        f64.const -0x1p-2 (;=-0.25;)
                        f64.add
                        local.tee 2
                        local.get 2
                        f64.mul
                        f64.add
                        local.tee 3
                        local.get 2
                        local.get 3
                        f64.add
                        f64.mul
                        f64.ge
                        if  ;; label = @11
                          local.get 9
                          i32.const 3
                          i32.or
                          local.tee 7
                          local.get 8
                          i32.ge_u
                          br_if 1 (;@10;)
                          br 5 (;@6;)
                        end
                        local.get 20
                        local.get 21
                        f64.const 0x1p+0 (;=1;)
                        f64.add
                        local.tee 2
                        local.get 2
                        f64.mul
                        f64.add
                        f64.const 0x1p-4 (;=0.0625;)
                        f64.le
                        if  ;; label = @11
                          local.get 9
                          i32.const 3
                          i32.or
                          local.tee 7
                          local.get 8
                          i32.lt_u
                          br_if 5 (;@6;)
                          local.get 7
                          local.get 8
                          i32.const 1049032
                          call 17
                          unreachable
                        end
                        local.get 6
                        br_if 1 (;@9;)
                        i32.const 0
                        local.set 1
                        f64.const -inf (;=-inf;)
                        br 2 (;@8;)
                      end
                      local.get 7
                      local.get 8
                      i32.const 1049048
                      call 17
                      unreachable
                    end
                    i32.const 0
                    local.set 1
                    f64.const 0x0p+0 (;=0;)
                    local.set 4
                    f64.const 0x0p+0 (;=0;)
                    local.set 5
                    f64.const 0x0p+0 (;=0;)
                    local.set 2
                    f64.const 0x0p+0 (;=0;)
                    local.set 3
                    i32.const 0
                    local.set 7
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 2
                        local.tee 17
                        local.get 2
                        f64.mul
                        local.tee 25
                        local.get 3
                        local.get 3
                        f64.mul
                        local.tee 26
                        f64.add
                        local.tee 2
                        f64.const 0x1p+2 (;=4;)
                        f64.gt
                        br_if 1 (;@9;)
                        local.get 21
                        local.get 25
                        local.get 26
                        f64.sub
                        f64.add
                        local.set 2
                        local.get 16
                        local.get 3
                        local.get 17
                        local.get 17
                        f64.add
                        f64.mul
                        f64.add
                        local.set 3
                        block  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          i32.const 20
                          i32.ne
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 7
                          local.get 2
                          local.get 5
                          f64.sub
                          f64.abs
                          f64.const 0x1.b7cdfd9d7bdbbp-34 (;=1e-10;)
                          f64.lt
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            local.set 5
                            local.get 3
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 4
                          f64.sub
                          local.get 2
                          local.set 5
                          local.get 3
                          local.set 4
                          f64.abs
                          f64.const 0x1.b7cdfd9d7bdbbp-34 (;=1e-10;)
                          f64.lt
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const -16777216
                          br 4 (;@7;)
                        end
                        local.get 6
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 3
                      local.get 3
                      f64.mul
                      local.get 2
                      local.get 2
                      f64.mul
                      f64.add
                      local.set 2
                      local.get 6
                      local.set 1
                    end
                    local.get 2
                    call 9
                    f64.const 0x1p-1 (;=0.5;)
                    f64.mul
                  end
                  local.set 2
                  i32.const -16777216
                  local.get 1
                  local.get 6
                  i32.eq
                  br_if 0 (;@7;)
                  drop
                  local.get 1
                  f64.convert_i32_u
                  f64.const 0x1p+0 (;=1;)
                  f64.add
                  local.get 2
                  f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
                  f64.div
                  call 9
                  f64.const 0x1.62e42fefa39efp-1 (;=0.693147;)
                  f64.div
                  f64.sub
                  local.tee 2
                  local.get 2
                  f64.const 0x1p-5 (;=0.03125;)
                  f64.mul
                  f64.trunc
                  f64.const -0x1p+5 (;=-32;)
                  f64.mul
                  f64.add
                  local.get 2
                  f64.copysign
                  f64.const 0x1p-5 (;=0.03125;)
                  f64.mul
                  local.tee 2
                  f64.const 0x1.54fdf3b645a1dp-2 (;=0.333;)
                  f64.add
                  f64.const 0x1.921fb54442d18p+2 (;=6.28319;)
                  f64.mul
                  call 4
                  local.set 4
                  i32.const 255
                  local.get 2
                  f64.const 0x1.55810624dd2f2p-1 (;=0.667;)
                  f64.add
                  f64.const 0x1.921fb54442d18p+2 (;=6.28319;)
                  f64.mul
                  call 4
                  f64.const 0x1p-1 (;=0.5;)
                  f64.mul
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.const 0x1.fep+7 (;=255;)
                  f64.mul
                  local.tee 3
                  i32.trunc_sat_f64_u
                  i32.const 0
                  local.get 3
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  select
                  local.get 3
                  f64.const 0x1.fep+7 (;=255;)
                  f64.gt
                  select
                  i32.const 16
                  i32.shl
                  i32.const 255
                  local.get 4
                  f64.const 0x1p-1 (;=0.5;)
                  f64.mul
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.const 0x1.fep+7 (;=255;)
                  f64.mul
                  local.tee 3
                  i32.trunc_sat_f64_u
                  i32.const 0
                  local.get 3
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  select
                  local.get 3
                  f64.const 0x1.fep+7 (;=255;)
                  f64.gt
                  select
                  i32.const 8
                  i32.shl
                  i32.or
                  i32.const 255
                  local.get 2
                  f64.const 0x0p+0 (;=0;)
                  f64.add
                  f64.const 0x1.921fb54442d18p+2 (;=6.28319;)
                  f64.mul
                  call 4
                  f64.const 0x1p-1 (;=0.5;)
                  f64.mul
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.const 0x1.fep+7 (;=255;)
                  f64.mul
                  local.tee 2
                  i32.trunc_sat_f64_u
                  i32.const 0
                  local.get 2
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  select
                  local.get 2
                  f64.const 0x1.fep+7 (;=255;)
                  f64.gt
                  select
                  i32.or
                end
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    local.get 9
                    i32.gt_u
                    if  ;; label = @9
                      local.get 0
                      local.get 9
                      i32.add
                      local.get 1
                      i32.store8
                      local.get 9
                      i32.const 1
                      i32.or
                      local.tee 7
                      local.get 8
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 7
                      i32.add
                      local.get 1
                      i32.const 8
                      i32.shr_u
                      i32.store8
                      local.get 9
                      i32.const 2
                      i32.or
                      local.tee 7
                      local.get 8
                      i32.ge_u
                      br_if 2 (;@7;)
                      local.get 0
                      local.get 7
                      i32.add
                      local.get 1
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 9
                      i32.const 3
                      i32.or
                      local.tee 7
                      local.get 8
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 7
                      local.get 8
                      i32.const 1049016
                      call 17
                      unreachable
                    end
                    local.get 9
                    local.get 8
                    i32.const 1048968
                    call 17
                    unreachable
                  end
                  local.get 7
                  local.get 8
                  i32.const 1048984
                  call 17
                  unreachable
                end
                local.get 7
                local.get 8
                i32.const 1049000
                call 17
                unreachable
              end
              local.get 0
              local.get 7
              i32.add
              i32.const 255
              i32.store8
              local.get 13
              i32.const 1
              i32.add
              local.tee 13
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.get 14
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 8
        i32.store offset=4
        local.get 10
        local.get 0
        i32.store
        br 1 (;@1;)
      end
      local.get 7
      local.get 8
      call 25
      unreachable
    end
    local.get 10
    i32.load
    local.get 10
    i32.load offset=4
    local.get 10
    i32.const 16
    i32.add
    global.set 0)