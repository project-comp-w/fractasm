(module
  (type (;0;) (func (param i32 i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32) (result i32)))
  (type (;3;) (func (param i32 i32 i32)))
  (type (;4;) (func (param i32)))
  (type (;5;) (func))
  (type (;6;) (func (param f64) (result f64)))
  (type (;7;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;8;) (func (result i32 i32)))
  (type (;9;) (func (param i32) (result i32)))
  (type (;10;) (func (param i32 i32 i32 i32 i32)))
  (type (;11;) (func (param i32 i32 f64 f64 f64 f64 i32) (result i32 i32)))
  (import "./fractal_wasm_bg.js" "__wbindgen_init_externref_table" (func (;0;) (type 5)))
  (func (;1;) (type 9) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 245
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const -65588
            i32.gt_u
            if  ;; label = @5
              i32.const 0
              local.set 0
              br 4 (;@1;)
            end
            local.get 0
            i32.const 11
            i32.add
            local.tee 2
            i32.const -8
            i32.and
            local.set 5
            i32.const 1050552
            i32.load
            local.tee 9
            i32.eqz
            br_if 2 (;@2;)
            i32.const 31
            local.set 6
            local.get 0
            i32.const 16777205
            i32.ge_u
            br_if 1 (;@3;)
            local.get 5
            i32.const 38
            local.get 2
            i32.const 8
            i32.shr_u
            i32.clz
            local.tee 0
            i32.sub
            i32.shr_u
            i32.const 1
            i32.and
            local.get 0
            i32.const 1
            i32.shl
            i32.sub
            i32.const 62
            i32.add
            local.set 6
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 1050548
                    i32.load
                    local.tee 4
                    i32.const 16
                    local.get 0
                    i32.const 11
                    i32.add
                    i32.const 504
                    i32.and
                    local.get 0
                    i32.const 11
                    i32.lt_u
                    select
                    local.tee 5
                    i32.const 3
                    i32.shr_u
                    local.tee 0
                    i32.shr_u
                    local.tee 1
                    i32.const 3
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      i32.const -1
                      i32.xor
                      i32.const 1
                      i32.and
                      local.get 0
                      i32.add
                      local.tee 7
                      i32.const 3
                      i32.shl
                      local.tee 1
                      i32.const 1050284
                      i32.add
                      local.tee 0
                      local.get 1
                      i32.const 1050292
                      i32.add
                      i32.load
                      local.tee 2
                      i32.load offset=8
                      local.tee 3
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 3
                      local.get 0
                      i32.store offset=12
                      local.get 0
                      local.get 3
                      i32.store offset=8
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 1050556
                    i32.load
                    i32.le_u
                    br_if 6 (;@2;)
                    local.get 1
                    br_if 2 (;@6;)
                    i32.const 1050552
                    i32.load
                    local.tee 0
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 0
                    i32.ctz
                    i32.const 2
                    i32.shl
                    i32.const 1050140
                    i32.add
                    i32.load
                    local.tee 1
                    i32.load offset=4
                    i32.const -8
                    i32.and
                    local.get 5
                    i32.sub
                    local.set 3
                    local.get 1
                    local.set 2
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=16
                        local.tee 0
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=20
                        local.tee 0
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=24
                        local.set 6
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            local.get 2
                            i32.load offset=12
                            local.tee 0
                            i32.eq
                            if  ;; label = @13
                              local.get 2
                              i32.const 20
                              i32.const 16
                              local.get 2
                              i32.load offset=20
                              local.tee 0
                              select
                              i32.add
                              i32.load
                              local.tee 1
                              br_if 1 (;@12;)
                              i32.const 0
                              local.set 0
                              br 2 (;@11;)
                            end
                            local.get 2
                            i32.load offset=8
                            local.tee 1
                            local.get 0
                            i32.store offset=12
                            local.get 0
                            local.get 1
                            i32.store offset=8
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 20
                          i32.add
                          local.get 2
                          i32.const 16
                          i32.add
                          local.get 0
                          select
                          local.set 4
                          loop  ;; label = @12
                            local.get 4
                            local.set 7
                            local.get 1
                            local.tee 0
                            i32.const 20
                            i32.add
                            local.get 0
                            i32.const 16
                            i32.add
                            local.get 0
                            i32.load offset=20
                            local.tee 1
                            select
                            local.set 4
                            local.get 0
                            i32.const 20
                            i32.const 16
                            local.get 1
                            select
                            i32.add
                            i32.load
                            local.tee 1
                            br_if 0 (;@12;)
                          end
                          local.get 7
                          i32.const 0
                          i32.store
                        end
                        local.get 6
                        i32.eqz
                        br_if 6 (;@4;)
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=28
                          i32.const 2
                          i32.shl
                          i32.const 1050140
                          i32.add
                          local.tee 1
                          i32.load
                          local.get 2
                          i32.ne
                          if  ;; label = @12
                            local.get 2
                            local.get 6
                            i32.load offset=16
                            i32.ne
                            if  ;; label = @13
                              local.get 6
                              local.get 0
                              i32.store offset=20
                              local.get 0
                              br_if 2 (;@11;)
                              br 9 (;@4;)
                            end
                            local.get 6
                            local.get 0
                            i32.store offset=16
                            local.get 0
                            br_if 1 (;@11;)
                            br 8 (;@4;)
                          end
                          local.get 1
                          local.get 0
                          i32.store
                          local.get 0
                          i32.eqz
                          br_if 6 (;@5;)
                        end
                        local.get 0
                        local.get 6
                        i32.store offset=24
                        local.get 2
                        i32.load offset=16
                        local.tee 1
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          i32.store offset=16
                          local.get 1
                          local.get 0
                          i32.store offset=24
                        end
                        local.get 2
                        i32.load offset=20
                        local.tee 1
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 0
                        local.get 1
                        i32.store offset=20
                        local.get 1
                        local.get 0
                        i32.store offset=24
                        br 6 (;@4;)
                      end
                      local.get 0
                      i32.load offset=4
                      i32.const -8
                      i32.and
                      local.get 5
                      i32.sub
                      local.tee 1
                      local.get 3
                      local.get 1
                      local.get 3
                      i32.lt_u
                      local.tee 1
                      select
                      local.set 3
                      local.get 0
                      local.get 2
                      local.get 1
                      select
                      local.set 2
                      local.get 0
                      local.set 1
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  i32.const 1050548
                  local.get 4
                  i32.const -2
                  local.get 7
                  i32.rotl
                  i32.and
                  i32.store
                end
                local.get 2
                i32.const 8
                i32.add
                local.set 0
                local.get 2
                local.get 1
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 1
                local.get 2
                i32.add
                local.tee 1
                local.get 1
                i32.load offset=4
                i32.const 1
                i32.or
                i32.store offset=4
                br 5 (;@1;)
              end
              block  ;; label = @6
                i32.const 2
                local.get 0
                i32.shl
                local.tee 2
                i32.const 0
                local.get 2
                i32.sub
                i32.or
                local.get 1
                local.get 0
                i32.shl
                i32.and
                i32.ctz
                local.tee 7
                i32.const 3
                i32.shl
                local.tee 1
                i32.const 1050284
                i32.add
                local.tee 2
                local.get 1
                i32.const 1050292
                i32.add
                i32.load
                local.tee 0
                i32.load offset=8
                local.tee 3
                i32.ne
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.store offset=12
                  local.get 2
                  local.get 3
                  i32.store offset=8
                  br 1 (;@6;)
                end
                i32.const 1050548
                local.get 4
                i32.const -2
                local.get 7
                i32.rotl
                i32.and
                i32.store
              end
              local.get 0
              local.get 5
              i32.const 3
              i32.or
              i32.store offset=4
              local.get 0
              local.get 5
              i32.add
              local.tee 6
              local.get 1
              local.get 5
              i32.sub
              local.tee 7
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 1
              i32.add
              local.get 7
              i32.store
              i32.const 1050556
              i32.load
              local.tee 2
              if  ;; label = @6
                i32.const 1050564
                i32.load
                local.set 1
                block  ;; label = @7
                  i32.const 1050548
                  i32.load
                  local.tee 4
                  i32.const 1
                  local.get 2
                  i32.const 3
                  i32.shr_u
                  i32.shl
                  local.tee 3
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1050548
                    local.get 3
                    local.get 4
                    i32.or
                    i32.store
                    local.get 2
                    i32.const -8
                    i32.and
                    i32.const 1050284
                    i32.add
                    local.tee 3
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const -8
                  i32.and
                  local.tee 2
                  i32.const 1050284
                  i32.add
                  local.set 4
                  local.get 2
                  i32.const 1050292
                  i32.add
                  i32.load
                  local.set 3
                end
                local.get 4
                local.get 1
                i32.store offset=8
                local.get 3
                local.get 1
                i32.store offset=12
                local.get 1
                local.get 4
                i32.store offset=12
                local.get 1
                local.get 3
                i32.store offset=8
              end
              local.get 0
              i32.const 8
              i32.add
              local.set 0
              i32.const 1050564
              local.get 6
              i32.store
              i32.const 1050556
              local.get 7
              i32.store
              br 4 (;@1;)
            end
            i32.const 1050552
            i32.const 1050552
            i32.load
            i32.const -2
            local.get 2
            i32.load offset=28
            i32.rotl
            i32.and
            i32.store
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 16
              i32.ge_u
              if  ;; label = @6
                local.get 2
                local.get 5
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 2
                local.get 5
                i32.add
                local.tee 7
                local.get 3
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 3
                local.get 7
                i32.add
                local.get 3
                i32.store
                i32.const 1050556
                i32.load
                local.tee 1
                i32.eqz
                br_if 1 (;@5;)
                i32.const 1050564
                i32.load
                local.set 0
                block  ;; label = @7
                  i32.const 1050548
                  i32.load
                  local.tee 4
                  i32.const 1
                  local.get 1
                  i32.const 3
                  i32.shr_u
                  i32.shl
                  local.tee 6
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1050548
                    local.get 4
                    local.get 6
                    i32.or
                    i32.store
                    local.get 1
                    i32.const -8
                    i32.and
                    i32.const 1050284
                    i32.add
                    local.tee 4
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const -8
                  i32.and
                  local.tee 4
                  i32.const 1050284
                  i32.add
                  local.set 1
                  local.get 4
                  i32.const 1050292
                  i32.add
                  i32.load
                  local.set 4
                end
                local.get 1
                local.get 0
                i32.store offset=8
                local.get 4
                local.get 0
                i32.store offset=12
                local.get 0
                local.get 1
                i32.store offset=12
                local.get 0
                local.get 4
                i32.store offset=8
                br 1 (;@5;)
              end
              local.get 2
              local.get 3
              local.get 5
              i32.add
              local.tee 0
              i32.const 3
              i32.or
              i32.store offset=4
              local.get 0
              local.get 2
              i32.add
              local.tee 0
              local.get 0
              i32.load offset=4
              i32.const 1
              i32.or
              i32.store offset=4
              br 1 (;@4;)
            end
            i32.const 1050564
            local.get 7
            i32.store
            i32.const 1050556
            local.get 3
            i32.store
          end
          local.get 2
          i32.const 8
          i32.add
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 0
        local.get 5
        i32.sub
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 2
              i32.shl
              i32.const 1050140
              i32.add
              i32.load
              local.tee 2
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 0
                br 1 (;@5;)
              end
              local.get 5
              i32.const 25
              local.get 6
              i32.const 1
              i32.shr_u
              i32.sub
              i32.const 0
              local.get 6
              i32.const 31
              i32.ne
              select
              i32.shl
              local.set 4
              i32.const 0
              local.set 0
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.const -8
                  i32.and
                  local.tee 7
                  local.get 5
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 5
                  i32.sub
                  local.tee 7
                  local.get 3
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 2
                  local.set 1
                  local.get 7
                  local.tee 3
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 3
                  local.get 1
                  local.set 0
                  br 3 (;@4;)
                end
                local.get 2
                i32.load offset=20
                local.tee 7
                local.get 0
                local.get 7
                local.get 2
                local.get 4
                i32.const 29
                i32.shr_u
                i32.const 4
                i32.and
                i32.add
                i32.load offset=16
                local.tee 2
                i32.ne
                select
                local.get 0
                local.get 7
                select
                local.set 0
                local.get 4
                i32.const 1
                i32.shl
                local.set 4
                local.get 2
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 1
            i32.or
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              i32.const 2
              local.get 6
              i32.shl
              local.tee 0
              i32.const 0
              local.get 0
              i32.sub
              i32.or
              local.get 9
              i32.and
              local.tee 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.ctz
              i32.const 2
              i32.shl
              i32.const 1050140
              i32.add
              i32.load
              local.set 0
            end
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=4
            i32.const -8
            i32.and
            local.tee 2
            local.get 5
            i32.sub
            local.tee 4
            local.get 3
            local.get 3
            local.get 4
            i32.gt_u
            local.tee 4
            select
            local.get 2
            local.get 5
            i32.lt_u
            local.tee 2
            select
            local.set 3
            local.get 1
            local.get 0
            local.get 1
            local.get 4
            select
            local.get 2
            select
            local.set 1
            local.get 0
            i32.load offset=16
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 2
            else
              local.get 0
              i32.load offset=20
            end
            local.tee 0
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1050556
        i32.load
        local.tee 0
        i32.le_u
        local.get 3
        local.get 0
        local.get 5
        i32.sub
        i32.ge_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 1
            i32.load offset=12
            local.tee 0
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 20
              i32.const 16
              local.get 1
              i32.load offset=20
              local.tee 0
              select
              i32.add
              i32.load
              local.tee 2
              br_if 1 (;@4;)
              i32.const 0
              local.set 0
              br 2 (;@3;)
            end
            local.get 1
            i32.load offset=8
            local.tee 2
            local.get 0
            i32.store offset=12
            local.get 0
            local.get 2
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 1
          i32.const 20
          i32.add
          local.get 1
          i32.const 16
          i32.add
          local.get 0
          select
          local.set 4
          loop  ;; label = @4
            local.get 4
            local.set 7
            local.get 2
            local.tee 0
            i32.const 20
            i32.add
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.load offset=20
            local.tee 2
            select
            local.set 4
            local.get 0
            i32.const 20
            i32.const 16
            local.get 2
            select
            i32.add
            i32.load
            local.tee 2
            br_if 0 (;@4;)
          end
          local.get 7
          i32.const 0
          i32.store
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=28
              i32.const 2
              i32.shl
              i32.const 1050140
              i32.add
              local.tee 2
              i32.load
              local.get 1
              i32.ne
              if  ;; label = @6
                local.get 1
                local.get 6
                i32.load offset=16
                i32.ne
                if  ;; label = @7
                  local.get 6
                  local.get 0
                  i32.store offset=20
                  local.get 0
                  br_if 2 (;@5;)
                  br 4 (;@3;)
                end
                local.get 6
                local.get 0
                i32.store offset=16
                local.get 0
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 2
              local.get 0
              i32.store
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 6
            i32.store offset=24
            local.get 1
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.store offset=16
              local.get 2
              local.get 0
              i32.store offset=24
            end
            local.get 1
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.store offset=20
            local.get 2
            local.get 0
            i32.store offset=24
            br 1 (;@3;)
          end
          i32.const 1050552
          i32.const 1050552
          i32.load
          i32.const -2
          local.get 1
          i32.load offset=28
          i32.rotl
          i32.and
          i32.store
        end
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.ge_u
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 1
            local.get 5
            i32.add
            local.tee 0
            local.get 3
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 0
            local.get 3
            i32.add
            local.get 3
            i32.store
            local.get 3
            i32.const 256
            i32.ge_u
            if  ;; label = @5
              local.get 0
              local.get 3
              call 8
              br 2 (;@3;)
            end
            block  ;; label = @5
              i32.const 1050548
              i32.load
              local.tee 2
              i32.const 1
              local.get 3
              i32.const 3
              i32.shr_u
              i32.shl
              local.tee 4
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1050548
                local.get 2
                local.get 4
                i32.or
                i32.store
                local.get 3
                i32.const 248
                i32.and
                i32.const 1050284
                i32.add
                local.tee 3
                local.set 2
                br 1 (;@5;)
              end
              local.get 3
              i32.const 248
              i32.and
              local.tee 4
              i32.const 1050284
              i32.add
              local.set 2
              local.get 4
              i32.const 1050292
              i32.add
              i32.load
              local.set 3
            end
            local.get 2
            local.get 0
            i32.store offset=8
            local.get 3
            local.get 0
            i32.store offset=12
            local.get 0
            local.get 2
            i32.store offset=12
            local.get 0
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 1
          local.get 3
          local.get 5
          i32.add
          local.tee 0
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 0
          local.get 1
          i32.add
          local.tee 0
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
        end
        local.get 1
        i32.const 8
        i32.add
        local.tee 0
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 1050556
                i32.load
                local.tee 1
                i32.gt_u
                if  ;; label = @7
                  local.get 5
                  i32.const 1050560
                  i32.load
                  local.tee 0
                  i32.ge_u
                  if  ;; label = @8
                    local.get 8
                    i32.const 4
                    i32.add
                    local.set 0
                    block (result i32)  ;; label = @9
                      local.get 5
                      i32.const 65583
                      i32.add
                      i32.const -65536
                      i32.and
                      local.tee 1
                      i32.const 16
                      i32.shr_u
                      local.get 1
                      i32.const 65535
                      i32.and
                      i32.const 0
                      i32.ne
                      i32.add
                      local.tee 1
                      memory.grow
                      local.tee 4
                      i32.const -1
                      i32.eq
                      if  ;; label = @10
                        i32.const 0
                        local.set 1
                        i32.const 0
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 16
                      i32.shl
                      local.tee 2
                      i32.const 16
                      i32.sub
                      local.get 2
                      local.get 4
                      i32.const 16
                      i32.shl
                      local.tee 1
                      i32.const 0
                      local.get 2
                      i32.sub
                      i32.eq
                      select
                    end
                    local.set 2
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 0
                    local.get 2
                    i32.store offset=4
                    local.get 0
                    local.get 1
                    i32.store
                    local.get 8
                    i32.load offset=4
                    local.tee 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 0
                      br 8 (;@1;)
                    end
                    local.get 8
                    i32.load offset=12
                    local.set 7
                    i32.const 1050572
                    local.get 8
                    i32.load offset=8
                    local.tee 4
                    i32.const 1050572
                    i32.load
                    i32.add
                    local.tee 0
                    i32.store
                    i32.const 1050576
                    local.get 0
                    i32.const 1050576
                    i32.load
                    local.tee 2
                    local.get 0
                    local.get 2
                    i32.gt_u
                    select
                    i32.store
                    block  ;; label = @9
                      block  ;; label = @10
                        i32.const 1050568
                        i32.load
                        local.tee 2
                        if  ;; label = @11
                          i32.const 1050268
                          local.set 0
                          loop  ;; label = @12
                            local.get 1
                            local.get 0
                            i32.load
                            local.tee 3
                            local.get 0
                            i32.load offset=4
                            local.tee 6
                            i32.add
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 0
                            i32.load offset=8
                            local.tee 0
                            br_if 0 (;@12;)
                          end
                          br 2 (;@9;)
                        end
                        i32.const 1050584
                        i32.load
                        local.tee 0
                        i32.const 0
                        local.get 0
                        local.get 1
                        i32.le_u
                        select
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1050584
                          local.get 1
                          i32.store
                        end
                        i32.const 1050588
                        i32.const 4095
                        i32.store
                        i32.const 1050280
                        local.get 7
                        i32.store
                        i32.const 1050272
                        local.get 4
                        i32.store
                        i32.const 1050268
                        local.get 1
                        i32.store
                        i32.const 1050296
                        i32.const 1050284
                        i32.store
                        i32.const 1050304
                        i32.const 1050292
                        i32.store
                        i32.const 1050292
                        i32.const 1050284
                        i32.store
                        i32.const 1050312
                        i32.const 1050300
                        i32.store
                        i32.const 1050300
                        i32.const 1050292
                        i32.store
                        i32.const 1050320
                        i32.const 1050308
                        i32.store
                        i32.const 1050308
                        i32.const 1050300
                        i32.store
                        i32.const 1050328
                        i32.const 1050316
                        i32.store
                        i32.const 1050316
                        i32.const 1050308
                        i32.store
                        i32.const 1050336
                        i32.const 1050324
                        i32.store
                        i32.const 1050324
                        i32.const 1050316
                        i32.store
                        i32.const 1050344
                        i32.const 1050332
                        i32.store
                        i32.const 1050332
                        i32.const 1050324
                        i32.store
                        i32.const 1050352
                        i32.const 1050340
                        i32.store
                        i32.const 1050340
                        i32.const 1050332
                        i32.store
                        i32.const 1050360
                        i32.const 1050348
                        i32.store
                        i32.const 1050348
                        i32.const 1050340
                        i32.store
                        i32.const 1050356
                        i32.const 1050348
                        i32.store
                        i32.const 1050368
                        i32.const 1050356
                        i32.store
                        i32.const 1050364
                        i32.const 1050356
                        i32.store
                        i32.const 1050376
                        i32.const 1050364
                        i32.store
                        i32.const 1050372
                        i32.const 1050364
                        i32.store
                        i32.const 1050384
                        i32.const 1050372
                        i32.store
                        i32.const 1050380
                        i32.const 1050372
                        i32.store
                        i32.const 1050392
                        i32.const 1050380
                        i32.store
                        i32.const 1050388
                        i32.const 1050380
                        i32.store
                        i32.const 1050400
                        i32.const 1050388
                        i32.store
                        i32.const 1050396
                        i32.const 1050388
                        i32.store
                        i32.const 1050408
                        i32.const 1050396
                        i32.store
                        i32.const 1050404
                        i32.const 1050396
                        i32.store
                        i32.const 1050416
                        i32.const 1050404
                        i32.store
                        i32.const 1050412
                        i32.const 1050404
                        i32.store
                        i32.const 1050424
                        i32.const 1050412
                        i32.store
                        i32.const 1050432
                        i32.const 1050420
                        i32.store
                        i32.const 1050420
                        i32.const 1050412
                        i32.store
                        i32.const 1050440
                        i32.const 1050428
                        i32.store
                        i32.const 1050428
                        i32.const 1050420
                        i32.store
                        i32.const 1050448
                        i32.const 1050436
                        i32.store
                        i32.const 1050436
                        i32.const 1050428
                        i32.store
                        i32.const 1050456
                        i32.const 1050444
                        i32.store
                        i32.const 1050444
                        i32.const 1050436
                        i32.store
                        i32.const 1050464
                        i32.const 1050452
                        i32.store
                        i32.const 1050452
                        i32.const 1050444
                        i32.store
                        i32.const 1050472
                        i32.const 1050460
                        i32.store
                        i32.const 1050460
                        i32.const 1050452
                        i32.store
                        i32.const 1050480
                        i32.const 1050468
                        i32.store
                        i32.const 1050468
                        i32.const 1050460
                        i32.store
                        i32.const 1050488
                        i32.const 1050476
                        i32.store
                        i32.const 1050476
                        i32.const 1050468
                        i32.store
                        i32.const 1050496
                        i32.const 1050484
                        i32.store
                        i32.const 1050484
                        i32.const 1050476
                        i32.store
                        i32.const 1050504
                        i32.const 1050492
                        i32.store
                        i32.const 1050492
                        i32.const 1050484
                        i32.store
                        i32.const 1050512
                        i32.const 1050500
                        i32.store
                        i32.const 1050500
                        i32.const 1050492
                        i32.store
                        i32.const 1050520
                        i32.const 1050508
                        i32.store
                        i32.const 1050508
                        i32.const 1050500
                        i32.store
                        i32.const 1050528
                        i32.const 1050516
                        i32.store
                        i32.const 1050516
                        i32.const 1050508
                        i32.store
                        i32.const 1050536
                        i32.const 1050524
                        i32.store
                        i32.const 1050524
                        i32.const 1050516
                        i32.store
                        i32.const 1050544
                        i32.const 1050532
                        i32.store
                        i32.const 1050532
                        i32.const 1050524
                        i32.store
                        i32.const 1050568
                        local.get 1
                        i32.const 15
                        i32.add
                        i32.const -8
                        i32.and
                        local.tee 0
                        i32.const 8
                        i32.sub
                        local.tee 2
                        i32.store
                        i32.const 1050540
                        i32.const 1050532
                        i32.store
                        i32.const 1050560
                        local.get 4
                        i32.const 40
                        i32.sub
                        local.tee 4
                        local.get 1
                        local.get 0
                        i32.sub
                        i32.add
                        i32.const 8
                        i32.add
                        local.tee 0
                        i32.store
                        local.get 2
                        local.get 0
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get 1
                        local.get 4
                        i32.add
                        i32.const 40
                        i32.store offset=4
                        i32.const 1050580
                        i32.const 2097152
                        i32.store
                        br 8 (;@2;)
                      end
                      local.get 2
                      local.get 3
                      i32.lt_u
                      local.get 1
                      local.get 2
                      i32.le_u
                      i32.or
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=12
                      local.tee 3
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 1
                      i32.shr_u
                      local.get 7
                      i32.eq
                      br_if 3 (;@6;)
                    end
                    i32.const 1050584
                    i32.const 1050584
                    i32.load
                    local.tee 0
                    local.get 1
                    local.get 0
                    local.get 1
                    i32.lt_u
                    select
                    i32.store
                    local.get 1
                    local.get 4
                    i32.add
                    local.set 3
                    i32.const 1050268
                    local.set 0
                    block  ;; label = @9
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          local.get 0
                          i32.load
                          local.tee 6
                          i32.ne
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=8
                            local.tee 0
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 0
                        i32.load offset=12
                        local.tee 3
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 1
                        i32.shr_u
                        local.get 7
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      i32.const 1050268
                      local.set 0
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          local.get 0
                          i32.load
                          local.tee 3
                          i32.ge_u
                          if  ;; label = @12
                            local.get 2
                            local.get 3
                            local.get 0
                            i32.load offset=4
                            i32.add
                            local.tee 6
                            i32.lt_u
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=8
                          local.set 0
                          br 1 (;@10;)
                        end
                      end
                      i32.const 1050568
                      local.get 1
                      i32.const 15
                      i32.add
                      i32.const -8
                      i32.and
                      local.tee 0
                      i32.const 8
                      i32.sub
                      local.tee 3
                      i32.store
                      i32.const 1050560
                      local.get 4
                      i32.const 40
                      i32.sub
                      local.tee 9
                      local.get 1
                      local.get 0
                      i32.sub
                      i32.add
                      i32.const 8
                      i32.add
                      local.tee 0
                      i32.store
                      local.get 3
                      local.get 0
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 1
                      local.get 9
                      i32.add
                      i32.const 40
                      i32.store offset=4
                      i32.const 1050580
                      i32.const 2097152
                      i32.store
                      local.get 2
                      local.get 6
                      i32.const 32
                      i32.sub
                      i32.const -8
                      i32.and
                      i32.const 8
                      i32.sub
                      local.tee 0
                      local.get 0
                      local.get 2
                      i32.const 16
                      i32.add
                      i32.lt_u
                      select
                      local.tee 3
                      i32.const 27
                      i32.store offset=4
                      i32.const 1050268
                      i64.load align=4
                      local.set 10
                      local.get 3
                      i32.const 16
                      i32.add
                      i32.const 1050276
                      i64.load align=4
                      i64.store align=4
                      local.get 3
                      i32.const 8
                      i32.add
                      local.tee 0
                      local.get 10
                      i64.store align=4
                      i32.const 1050280
                      local.get 7
                      i32.store
                      i32.const 1050272
                      local.get 4
                      i32.store
                      i32.const 1050268
                      local.get 1
                      i32.store
                      i32.const 1050276
                      local.get 0
                      i32.store
                      local.get 3
                      i32.const 28
                      i32.add
                      local.set 0
                      loop  ;; label = @10
                        local.get 0
                        i32.const 7
                        i32.store
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 0
                        local.get 6
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      local.get 3
                      i32.eq
                      br_if 7 (;@2;)
                      local.get 3
                      local.get 3
                      i32.load offset=4
                      i32.const -2
                      i32.and
                      i32.store offset=4
                      local.get 2
                      local.get 3
                      local.get 2
                      i32.sub
                      local.tee 0
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 3
                      local.get 0
                      i32.store
                      local.get 0
                      i32.const 256
                      i32.ge_u
                      if  ;; label = @10
                        local.get 2
                        local.get 0
                        call 8
                        br 8 (;@2;)
                      end
                      block  ;; label = @10
                        i32.const 1050548
                        i32.load
                        local.tee 1
                        i32.const 1
                        local.get 0
                        i32.const 3
                        i32.shr_u
                        i32.shl
                        local.tee 4
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1050548
                          local.get 1
                          local.get 4
                          i32.or
                          i32.store
                          local.get 0
                          i32.const 248
                          i32.and
                          i32.const 1050284
                          i32.add
                          local.tee 0
                          local.set 1
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 248
                        i32.and
                        local.tee 0
                        i32.const 1050284
                        i32.add
                        local.set 1
                        local.get 0
                        i32.const 1050292
                        i32.add
                        i32.load
                        local.set 0
                      end
                      local.get 1
                      local.get 2
                      i32.store offset=8
                      local.get 0
                      local.get 2
                      i32.store offset=12
                      local.get 2
                      local.get 1
                      i32.store offset=12
                      local.get 2
                      local.get 0
                      i32.store offset=8
                      br 7 (;@2;)
                    end
                    local.get 0
                    local.get 1
                    i32.store
                    local.get 0
                    local.get 0
                    i32.load offset=4
                    local.get 4
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i32.const 15
                    i32.add
                    i32.const -8
                    i32.and
                    i32.const 8
                    i32.sub
                    local.tee 4
                    local.get 5
                    i32.const 3
                    i32.or
                    i32.store offset=4
                    local.get 6
                    i32.const 15
                    i32.add
                    i32.const -8
                    i32.and
                    i32.const 8
                    i32.sub
                    local.tee 3
                    local.get 4
                    local.get 5
                    i32.add
                    local.tee 0
                    i32.sub
                    local.set 5
                    local.get 3
                    i32.const 1050568
                    i32.load
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 3
                    i32.const 1050564
                    i32.load
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 3
                    i32.load offset=4
                    local.tee 2
                    i32.const 3
                    i32.and
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.const -8
                      i32.and
                      local.tee 1
                      call 7
                      local.get 1
                      local.get 5
                      i32.add
                      local.set 5
                      local.get 1
                      local.get 3
                      i32.add
                      local.tee 3
                      i32.load offset=4
                      local.set 2
                    end
                    local.get 3
                    local.get 2
                    i32.const -2
                    i32.and
                    i32.store offset=4
                    local.get 0
                    local.get 5
                    i32.const 1
                    i32.or
                    i32.store offset=4
                    local.get 0
                    local.get 5
                    i32.add
                    local.get 5
                    i32.store
                    local.get 5
                    i32.const 256
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      local.get 5
                      call 8
                      br 6 (;@3;)
                    end
                    block  ;; label = @9
                      i32.const 1050548
                      i32.load
                      local.tee 1
                      i32.const 1
                      local.get 5
                      i32.const 3
                      i32.shr_u
                      i32.shl
                      local.tee 2
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1050548
                        local.get 1
                        local.get 2
                        i32.or
                        i32.store
                        local.get 5
                        i32.const 248
                        i32.and
                        i32.const 1050284
                        i32.add
                        local.tee 5
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.const 248
                      i32.and
                      local.tee 1
                      i32.const 1050284
                      i32.add
                      local.set 3
                      local.get 1
                      i32.const 1050292
                      i32.add
                      i32.load
                      local.set 5
                    end
                    local.get 3
                    local.get 0
                    i32.store offset=8
                    local.get 5
                    local.get 0
                    i32.store offset=12
                    local.get 0
                    local.get 3
                    i32.store offset=12
                    local.get 0
                    local.get 5
                    i32.store offset=8
                    br 5 (;@3;)
                  end
                  i32.const 1050560
                  local.get 0
                  local.get 5
                  i32.sub
                  local.tee 1
                  i32.store
                  i32.const 1050568
                  i32.const 1050568
                  i32.load
                  local.tee 0
                  local.get 5
                  i32.add
                  local.tee 2
                  i32.store
                  local.get 2
                  local.get 1
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  local.get 5
                  i32.const 3
                  i32.or
                  i32.store offset=4
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 0
                  br 6 (;@1;)
                end
                i32.const 1050564
                i32.load
                local.set 0
                block  ;; label = @7
                  local.get 1
                  local.get 5
                  i32.sub
                  local.tee 2
                  i32.const 15
                  i32.le_u
                  if  ;; label = @8
                    i32.const 1050564
                    i32.const 0
                    i32.store
                    i32.const 1050556
                    i32.const 0
                    i32.store
                    local.get 0
                    local.get 1
                    i32.const 3
                    i32.or
                    i32.store offset=4
                    local.get 0
                    local.get 1
                    i32.add
                    local.tee 1
                    local.get 1
                    i32.load offset=4
                    i32.const 1
                    i32.or
                    i32.store offset=4
                    br 1 (;@7;)
                  end
                  i32.const 1050556
                  local.get 2
                  i32.store
                  i32.const 1050564
                  local.get 0
                  local.get 5
                  i32.add
                  local.tee 4
                  i32.store
                  local.get 4
                  local.get 2
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  local.get 1
                  i32.add
                  local.get 2
                  i32.store
                  local.get 0
                  local.get 5
                  i32.const 3
                  i32.or
                  i32.store offset=4
                end
                local.get 0
                i32.const 8
                i32.add
                local.set 0
                br 5 (;@1;)
              end
              local.get 0
              local.get 4
              local.get 6
              i32.add
              i32.store offset=4
              i32.const 1050568
              i32.const 1050568
              i32.load
              local.tee 0
              i32.const 15
              i32.add
              i32.const -8
              i32.and
              local.tee 1
              i32.const 8
              i32.sub
              local.tee 2
              i32.store
              i32.const 1050560
              i32.const 1050560
              i32.load
              local.get 4
              i32.add
              local.tee 4
              local.get 0
              local.get 1
              i32.sub
              i32.add
              i32.const 8
              i32.add
              local.tee 1
              i32.store
              local.get 2
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 4
              i32.add
              i32.const 40
              i32.store offset=4
              i32.const 1050580
              i32.const 2097152
              i32.store
              br 3 (;@2;)
            end
            i32.const 1050568
            local.get 0
            i32.store
            i32.const 1050560
            i32.const 1050560
            i32.load
            local.get 5
            i32.add
            local.tee 1
            i32.store
            local.get 0
            local.get 1
            i32.const 1
            i32.or
            i32.store offset=4
            br 1 (;@3;)
          end
          i32.const 1050564
          local.get 0
          i32.store
          i32.const 1050556
          i32.const 1050556
          i32.load
          local.get 5
          i32.add
          local.tee 1
          i32.store
          local.get 0
          local.get 1
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 0
          local.get 1
          i32.add
          local.get 1
          i32.store
        end
        local.get 4
        i32.const 8
        i32.add
        local.set 0
        br 1 (;@1;)
      end
      i32.const 0
      local.set 0
      i32.const 1050560
      i32.load
      local.tee 1
      local.get 5
      i32.le_u
      br_if 0 (;@1;)
      i32.const 1050560
      local.get 1
      local.get 5
      i32.sub
      local.tee 1
      i32.store
      i32.const 1050568
      i32.const 1050568
      i32.load
      local.tee 0
      local.get 5
      i32.add
      local.tee 2
      i32.store
      local.get 2
      local.get 1
      i32.const 1
      i32.or
      i32.store offset=4
      local.get 0
      local.get 5
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 0
      i32.const 8
      i32.add
      local.set 0
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  (func (;2;) (type 4) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 8
    i32.sub
    local.tee 1
    local.get 0
    i32.const 4
    i32.sub
    i32.load
    local.tee 3
    i32.const -8
    i32.and
    local.tee 0
    i32.add
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.tee 3
        local.get 0
        i32.add
        local.set 0
        local.get 1
        local.get 3
        i32.sub
        local.tee 1
        i32.const 1050564
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          i32.const 3
          i32.and
          i32.const 3
          i32.ne
          br_if 1 (;@2;)
          i32.const 1050556
          local.get 0
          i32.store
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const -2
          i32.and
          i32.store offset=4
          local.get 1
          local.get 0
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 2
          local.get 0
          i32.store
          return
        end
        local.get 1
        local.get 3
        call 7
      end
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1050588
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    local.tee 3
                    i32.const 2
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 1050568
                      i32.load
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 1050564
                      i32.load
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 3
                      i32.const -8
                      i32.and
                      local.tee 2
                      call 7
                      local.get 1
                      local.get 0
                      local.get 2
                      i32.add
                      local.tee 0
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 0
                      local.get 1
                      i32.add
                      local.get 0
                      i32.store
                      local.get 1
                      i32.const 1050564
                      i32.load
                      i32.ne
                      br_if 1 (;@8;)
                      i32.const 1050556
                      local.get 0
                      i32.store
                      return
                    end
                    local.get 2
                    local.get 3
                    i32.const -2
                    i32.and
                    i32.store offset=4
                    local.get 1
                    local.get 0
                    i32.const 1
                    i32.or
                    i32.store offset=4
                    local.get 0
                    local.get 1
                    i32.add
                    local.get 0
                    i32.store
                  end
                  local.get 0
                  i32.const 256
                  i32.lt_u
                  br_if 4 (;@3;)
                  local.get 1
                  local.get 0
                  call 8
                  i32.const 1050588
                  i32.const 1050588
                  i32.load
                  i32.const 1
                  i32.sub
                  local.tee 0
                  i32.store
                  local.get 0
                  br_if 6 (;@1;)
                  i32.const 1050276
                  i32.load
                  local.tee 0
                  br_if 2 (;@5;)
                  i32.const 4095
                  br 3 (;@4;)
                end
                i32.const 1050568
                local.get 1
                i32.store
                i32.const 1050560
                i32.const 1050560
                i32.load
                local.get 0
                i32.add
                local.tee 0
                i32.store
                local.get 1
                local.get 0
                i32.const 1
                i32.or
                i32.store offset=4
                i32.const 1050564
                i32.load
                local.get 1
                i32.eq
                if  ;; label = @7
                  i32.const 1050556
                  i32.const 0
                  i32.store
                  i32.const 1050564
                  i32.const 0
                  i32.store
                end
                local.get 0
                i32.const 1050580
                i32.load
                local.tee 2
                i32.le_u
                br_if 5 (;@1;)
                i32.const 1050568
                i32.load
                local.tee 0
                i32.eqz
                br_if 5 (;@1;)
                i32.const 1050560
                i32.load
                local.tee 3
                i32.const 41
                i32.lt_u
                br_if 4 (;@2;)
                i32.const 1050268
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.load
                  local.tee 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 0
                    local.get 4
                    local.get 1
                    i32.load offset=4
                    i32.add
                    i32.lt_u
                    br_if 6 (;@2;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.set 1
                  br 0 (;@7;)
                end
                unreachable
              end
              i32.const 1050564
              local.get 1
              i32.store
              i32.const 1050556
              i32.const 1050556
              i32.load
              local.get 0
              i32.add
              local.tee 0
              i32.store
              local.get 1
              local.get 0
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 1
              i32.add
              local.get 0
              i32.store
              return
            end
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 0
              i32.load offset=8
              local.tee 0
              br_if 0 (;@5;)
            end
            i32.const 4095
            local.get 1
            local.get 1
            i32.const 4095
            i32.le_u
            select
          end
          i32.store
          return
        end
        block  ;; label = @3
          i32.const 1050548
          i32.load
          local.tee 2
          i32.const 1
          local.get 0
          i32.const 3
          i32.shr_u
          i32.shl
          local.tee 3
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 1050548
            local.get 2
            local.get 3
            i32.or
            i32.store
            local.get 0
            i32.const 248
            i32.and
            i32.const 1050284
            i32.add
            local.tee 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.const 248
          i32.and
          local.tee 0
          i32.const 1050284
          i32.add
          local.set 2
          local.get 0
          i32.const 1050292
          i32.add
          i32.load
          local.set 0
        end
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=12
        local.get 1
        local.get 2
        i32.store offset=12
        local.get 1
        local.get 0
        i32.store offset=8
        return
      end
      i32.const 1050588
      i32.const 1050276
      i32.load
      local.tee 0
      if (result i32)  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.load offset=8
          local.tee 0
          br_if 0 (;@3;)
        end
        i32.const 4095
        local.get 1
        local.get 1
        i32.const 4095
        i32.le_u
        select
      else
        i32.const 4095
      end
      i32.store
      local.get 2
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      i32.const 1050580
      i32.const -1
      i32.store
    end)
  (func (;3;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 11
        i32.const 402653184
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 11
                i32.const 268435456
                i32.and
                if  ;; label = @7
                  local.get 0
                  i32.load16_u offset=14
                  local.tee 7
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 16
                i32.ge_u
                if  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.const 3
                        i32.add
                        i32.const -4
                        i32.and
                        local.tee 7
                        local.get 1
                        i32.sub
                        local.tee 9
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 9
                        i32.sub
                        local.tee 10
                        i32.const 2
                        i32.shr_u
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 7
                        i32.ne
                        if  ;; label = @11
                          local.get 1
                          local.get 7
                          i32.sub
                          local.tee 7
                          i32.const -4
                          i32.le_u
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 4
                              local.get 1
                              local.get 5
                              i32.add
                              local.tee 6
                              i32.load8_s
                              i32.const -65
                              i32.gt_s
                              i32.add
                              local.get 6
                              i32.const 1
                              i32.add
                              i32.load8_s
                              i32.const -65
                              i32.gt_s
                              i32.add
                              local.get 6
                              i32.const 2
                              i32.add
                              i32.load8_s
                              i32.const -65
                              i32.gt_s
                              i32.add
                              local.get 6
                              i32.const 3
                              i32.add
                              i32.load8_s
                              i32.const -65
                              i32.gt_s
                              i32.add
                              local.set 4
                              local.get 5
                              i32.const 4
                              i32.add
                              local.tee 5
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 1
                          local.get 5
                          i32.add
                          local.set 6
                          loop  ;; label = @12
                            local.get 4
                            local.get 6
                            i32.load8_s
                            i32.const -65
                            i32.gt_s
                            i32.add
                            local.set 4
                            local.get 6
                            i32.const 1
                            i32.add
                            local.set 6
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 1
                        local.get 9
                        i32.add
                        local.set 7
                        block  ;; label = @11
                          local.get 10
                          i32.const 3
                          i32.and
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 7
                          local.get 10
                          i32.const 2147483644
                          i32.and
                          i32.add
                          local.tee 6
                          i32.load8_s
                          i32.const -65
                          i32.gt_s
                          local.set 3
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 3
                          local.get 6
                          i32.load8_s offset=1
                          i32.const -65
                          i32.gt_s
                          i32.add
                          local.set 3
                          local.get 5
                          i32.const 2
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 3
                          local.get 6
                          i32.load8_s offset=2
                          i32.const -65
                          i32.gt_s
                          i32.add
                          local.set 3
                        end
                        local.get 3
                        local.get 4
                        i32.add
                        local.set 5
                        loop  ;; label = @11
                          local.get 7
                          local.set 3
                          local.get 8
                          i32.eqz
                          br_if 2 (;@9;)
                          i32.const 192
                          local.get 8
                          local.get 8
                          i32.const 192
                          i32.ge_u
                          select
                          local.tee 9
                          i32.const 3
                          i32.and
                          local.set 10
                          block  ;; label = @12
                            local.get 9
                            i32.const 2
                            i32.shl
                            local.tee 7
                            i32.const 1008
                            i32.and
                            local.tee 4
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 6
                              br 1 (;@12;)
                            end
                            local.get 3
                            local.get 4
                            i32.add
                            local.set 12
                            i32.const 0
                            local.set 6
                            local.get 3
                            local.set 4
                            loop  ;; label = @13
                              local.get 6
                              local.get 4
                              i32.load
                              local.tee 13
                              i32.const -1
                              i32.xor
                              i32.const 7
                              i32.shr_u
                              local.get 13
                              i32.const 6
                              i32.shr_u
                              i32.or
                              i32.const 16843009
                              i32.and
                              i32.add
                              local.get 4
                              i32.const 4
                              i32.add
                              i32.load
                              local.tee 6
                              i32.const -1
                              i32.xor
                              i32.const 7
                              i32.shr_u
                              local.get 6
                              i32.const 6
                              i32.shr_u
                              i32.or
                              i32.const 16843009
                              i32.and
                              i32.add
                              local.get 4
                              i32.const 8
                              i32.add
                              i32.load
                              local.tee 6
                              i32.const -1
                              i32.xor
                              i32.const 7
                              i32.shr_u
                              local.get 6
                              i32.const 6
                              i32.shr_u
                              i32.or
                              i32.const 16843009
                              i32.and
                              i32.add
                              local.get 4
                              i32.const 12
                              i32.add
                              i32.load
                              local.tee 6
                              i32.const -1
                              i32.xor
                              i32.const 7
                              i32.shr_u
                              local.get 6
                              i32.const 6
                              i32.shr_u
                              i32.or
                              i32.const 16843009
                              i32.and
                              i32.add
                              local.set 6
                              local.get 4
                              i32.const 16
                              i32.add
                              local.tee 4
                              local.get 12
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 8
                          local.get 9
                          i32.sub
                          local.set 8
                          local.get 3
                          local.get 7
                          i32.add
                          local.set 7
                          local.get 6
                          i32.const 8
                          i32.shr_u
                          i32.const 16711935
                          i32.and
                          local.get 6
                          i32.const 16711935
                          i32.and
                          i32.add
                          i32.const 65537
                          i32.mul
                          i32.const 16
                          i32.shr_u
                          local.get 5
                          i32.add
                          local.set 5
                          local.get 10
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                        block (result i32)  ;; label = @11
                          local.get 3
                          local.get 9
                          i32.const 252
                          i32.and
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 3
                          i32.load
                          local.tee 4
                          i32.const -1
                          i32.xor
                          i32.const 7
                          i32.shr_u
                          local.get 4
                          i32.const 6
                          i32.shr_u
                          i32.or
                          i32.const 16843009
                          i32.and
                          local.tee 4
                          local.get 10
                          i32.const 1
                          i32.eq
                          br_if 0 (;@11;)
                          drop
                          local.get 4
                          local.get 3
                          i32.load offset=4
                          local.tee 7
                          i32.const -1
                          i32.xor
                          i32.const 7
                          i32.shr_u
                          local.get 7
                          i32.const 6
                          i32.shr_u
                          i32.or
                          i32.const 16843009
                          i32.and
                          i32.add
                          local.tee 4
                          local.get 10
                          i32.const 2
                          i32.eq
                          br_if 0 (;@11;)
                          drop
                          local.get 3
                          i32.load offset=8
                          local.tee 3
                          i32.const -1
                          i32.xor
                          i32.const 7
                          i32.shr_u
                          local.get 3
                          i32.const 6
                          i32.shr_u
                          i32.or
                          i32.const 16843009
                          i32.and
                          local.get 4
                          i32.add
                        end
                        local.tee 3
                        i32.const 8
                        i32.shr_u
                        i32.const 459007
                        i32.and
                        local.get 3
                        i32.const 16711935
                        i32.and
                        i32.add
                        i32.const 65537
                        i32.mul
                        i32.const 16
                        i32.shr_u
                        local.get 5
                        i32.add
                        local.set 5
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                      drop
                      local.get 2
                      i32.const 3
                      i32.and
                      local.set 6
                      i32.const 0
                      local.set 7
                      local.get 2
                      i32.const 4
                      i32.ge_u
                      if  ;; label = @10
                        local.get 2
                        i32.const -4
                        i32.and
                        local.set 4
                        loop  ;; label = @11
                          local.get 5
                          local.get 1
                          local.get 7
                          i32.add
                          local.tee 3
                          i32.load8_s
                          i32.const -65
                          i32.gt_s
                          i32.add
                          local.get 3
                          i32.const 1
                          i32.add
                          i32.load8_s
                          i32.const -65
                          i32.gt_s
                          i32.add
                          local.get 3
                          i32.const 2
                          i32.add
                          i32.load8_s
                          i32.const -65
                          i32.gt_s
                          i32.add
                          local.get 3
                          i32.const 3
                          i32.add
                          i32.load8_s
                          i32.const -65
                          i32.gt_s
                          i32.add
                          local.set 5
                          local.get 4
                          local.get 7
                          i32.const 4
                          i32.add
                          local.tee 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 6
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      local.get 7
                      i32.add
                      local.set 4
                      loop  ;; label = @10
                        local.get 5
                        local.get 4
                        i32.load8_s
                        i32.const -65
                        i32.gt_s
                        i32.add
                        local.set 5
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                  end
                  local.set 5
                  br 4 (;@3;)
                end
                local.get 2
                i32.eqz
                br_if 3 (;@3;)
                local.get 2
                i32.const 3
                i32.and
                local.set 4
                local.get 2
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 12
                  i32.and
                  local.set 6
                  loop  ;; label = @8
                    local.get 5
                    local.get 1
                    local.get 3
                    i32.add
                    local.tee 7
                    i32.load8_s
                    i32.const -65
                    i32.gt_s
                    i32.add
                    local.get 7
                    i32.const 1
                    i32.add
                    i32.load8_s
                    i32.const -65
                    i32.gt_s
                    i32.add
                    local.get 7
                    i32.const 2
                    i32.add
                    i32.load8_s
                    i32.const -65
                    i32.gt_s
                    i32.add
                    local.get 7
                    i32.const 3
                    i32.add
                    i32.load8_s
                    i32.const -65
                    i32.gt_s
                    i32.add
                    local.set 5
                    local.get 6
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 4
                  i32.eqz
                  br_if 4 (;@3;)
                end
                local.get 1
                local.get 3
                i32.add
                local.set 3
                loop  ;; label = @7
                  local.get 5
                  local.get 3
                  i32.load8_s
                  i32.const -65
                  i32.gt_s
                  i32.add
                  local.set 5
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 4
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 1
              local.get 2
              i32.add
              local.set 6
              i32.const 0
              local.set 2
              local.get 1
              local.set 3
              local.get 7
              local.set 4
              loop  ;; label = @6
                local.get 3
                local.tee 5
                local.get 6
                i32.eq
                br_if 2 (;@4;)
                local.get 2
                block (result i32)  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.add
                  local.get 3
                  i32.load8_s
                  local.tee 2
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  drop
                  local.get 3
                  i32.const 2
                  i32.add
                  local.get 2
                  i32.const -32
                  i32.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 3
                  i32.const 4
                  i32.const 3
                  local.get 2
                  i32.const -17
                  i32.gt_u
                  select
                  i32.add
                end
                local.tee 3
                local.get 5
                i32.sub
                i32.add
                local.set 2
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 4
          end
          local.get 7
          local.get 4
          i32.sub
          local.set 5
        end
        local.get 5
        local.get 0
        i32.load16_u offset=12
        local.tee 3
        i32.ge_u
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        i32.sub
        local.set 7
        i32.const 0
        local.set 5
        i32.const 0
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 11
              i32.const 29
              i32.shr_u
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 7
            local.set 4
            br 1 (;@3;)
          end
          local.get 7
          i32.const 65534
          i32.and
          i32.const 1
          i32.shr_u
          local.set 4
        end
        local.get 11
        i32.const 2097151
        i32.and
        local.set 8
        local.get 0
        i32.load offset=4
        local.set 6
        local.get 0
        i32.load
        local.set 0
        loop  ;; label = @3
          local.get 5
          i32.const 65535
          i32.and
          local.get 4
          i32.const 65535
          i32.and
          i32.lt_u
          if  ;; label = @4
            i32.const 1
            local.set 3
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 0
            local.get 8
            local.get 6
            i32.load offset=16
            call_indirect (type 1)
            i32.eqz
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        i32.const 1
        local.set 3
        local.get 0
        local.get 1
        local.get 2
        local.get 6
        i32.load offset=12
        call_indirect (type 2)
        br_if 1 (;@1;)
        i32.const 0
        local.set 5
        local.get 7
        local.get 4
        i32.sub
        i32.const 65535
        i32.and
        local.set 1
        loop  ;; label = @3
          local.get 5
          i32.const 65535
          i32.and
          local.tee 2
          local.get 1
          i32.lt_u
          local.set 3
          local.get 1
          local.get 2
          i32.le_u
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 0
          local.get 8
          local.get 6
          i32.load offset=16
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=4
      i32.load offset=12
      call_indirect (type 2)
      local.set 3
    end
    local.get 3)
  (func (;4;) (type 6) (param f64) (result f64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    block (result f64)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i64.reinterpret_f64
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                i32.const 2147483647
                i32.and
                local.tee 4
                i32.const 1072243196
                i32.ge_u
                if  ;; label = @7
                  local.get 4
                  i32.const 2146435071
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 14
                  i32.const 8
                  i32.add
                  local.set 6
                  global.get 0
                  i32.const 48
                  i32.sub
                  local.tee 9
                  global.set 0
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i64.reinterpret_f64
                      local.tee 35
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.tee 3
                      i32.const 2147483647
                      i32.and
                      local.tee 4
                      i32.const 1074752123
                      i32.ge_u
                      if  ;; label = @10
                        local.get 4
                        i32.const 1075594812
                        i32.ge_u
                        if  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.const 1094263291
                              i32.ge_u
                              if  ;; label = @14
                                local.get 4
                                i32.const 2146435071
                                i32.gt_u
                                br_if 1 (;@13;)
                                local.get 9
                                local.get 35
                                i64.const 4503599627370495
                                i64.and
                                i64.const 4710765210229538816
                                i64.or
                                f64.reinterpret_i64
                                local.tee 0
                                i32.trunc_sat_f64_s
                                f64.convert_i32_s
                                local.tee 31
                                f64.store
                                local.get 9
                                local.get 0
                                local.get 31
                                f64.sub
                                f64.const 0x1p+24 (;=1.67772e+07;)
                                f64.mul
                                local.tee 0
                                i32.trunc_sat_f64_s
                                local.tee 3
                                f64.convert_i32_s
                                local.tee 31
                                f64.store offset=8
                                local.get 9
                                local.get 0
                                local.get 31
                                f64.sub
                                f64.const 0x1p+24 (;=1.67772e+07;)
                                f64.mul
                                local.tee 0
                                f64.store offset=16
                                local.get 9
                                i64.const 0
                                i64.store offset=40
                                local.get 9
                                i64.const 0
                                i64.store offset=32
                                local.get 9
                                i64.const 0
                                i64.store offset=24
                                global.get 0
                                i32.const 560
                                i32.sub
                                local.tee 1
                                global.set 0
                                local.get 1
                                i64.const 0
                                i64.store offset=152
                                local.get 1
                                i64.const 0
                                i64.store offset=144
                                local.get 1
                                i64.const 0
                                i64.store offset=136
                                local.get 1
                                i64.const 0
                                i64.store offset=128
                                local.get 1
                                i64.const 0
                                i64.store offset=120
                                local.get 1
                                i64.const 0
                                i64.store offset=112
                                local.get 1
                                i64.const 0
                                i64.store offset=104
                                local.get 1
                                i64.const 0
                                i64.store offset=96
                                local.get 1
                                i64.const 0
                                i64.store offset=88
                                local.get 1
                                i64.const 0
                                i64.store offset=80
                                local.get 1
                                i64.const 0
                                i64.store offset=72
                                local.get 1
                                i64.const 0
                                i64.store offset=64
                                local.get 1
                                i64.const 0
                                i64.store offset=56
                                local.get 1
                                i64.const 0
                                i64.store offset=48
                                local.get 1
                                i64.const 0
                                i64.store offset=40
                                local.get 1
                                i64.const 0
                                i64.store offset=32
                                local.get 1
                                i64.const 0
                                i64.store offset=24
                                local.get 1
                                i64.const 0
                                i64.store offset=16
                                local.get 1
                                i64.const 0
                                i64.store offset=8
                                local.get 1
                                i64.const 0
                                i64.store
                                local.get 1
                                i64.const 0
                                i64.store offset=312
                                local.get 1
                                i64.const 0
                                i64.store offset=304
                                local.get 1
                                i64.const 0
                                i64.store offset=296
                                local.get 1
                                i64.const 0
                                i64.store offset=288
                                local.get 1
                                i64.const 0
                                i64.store offset=280
                                local.get 1
                                i64.const 0
                                i64.store offset=272
                                local.get 1
                                i64.const 0
                                i64.store offset=264
                                local.get 1
                                i64.const 0
                                i64.store offset=256
                                local.get 1
                                i64.const 0
                                i64.store offset=248
                                local.get 1
                                i64.const 0
                                i64.store offset=240
                                local.get 1
                                i64.const 0
                                i64.store offset=232
                                local.get 1
                                i64.const 0
                                i64.store offset=224
                                local.get 1
                                i64.const 0
                                i64.store offset=216
                                local.get 1
                                i64.const 0
                                i64.store offset=208
                                local.get 1
                                i64.const 0
                                i64.store offset=200
                                local.get 1
                                i64.const 0
                                i64.store offset=192
                                local.get 1
                                i64.const 0
                                i64.store offset=184
                                local.get 1
                                i64.const 0
                                i64.store offset=176
                                local.get 1
                                i64.const 0
                                i64.store offset=168
                                local.get 1
                                i64.const 0
                                i64.store offset=160
                                local.get 1
                                i64.const 0
                                i64.store offset=472
                                local.get 1
                                i64.const 0
                                i64.store offset=464
                                local.get 1
                                i64.const 0
                                i64.store offset=456
                                local.get 1
                                i64.const 0
                                i64.store offset=448
                                local.get 1
                                i64.const 0
                                i64.store offset=440
                                local.get 1
                                i64.const 0
                                i64.store offset=432
                                local.get 1
                                i64.const 0
                                i64.store offset=424
                                local.get 1
                                i64.const 0
                                i64.store offset=416
                                local.get 1
                                i64.const 0
                                i64.store offset=408
                                local.get 1
                                i64.const 0
                                i64.store offset=400
                                local.get 1
                                i64.const 0
                                i64.store offset=392
                                local.get 1
                                i64.const 0
                                i64.store offset=384
                                local.get 1
                                i64.const 0
                                i64.store offset=376
                                local.get 1
                                i64.const 0
                                i64.store offset=368
                                local.get 1
                                i64.const 0
                                i64.store offset=360
                                local.get 1
                                i64.const 0
                                i64.store offset=352
                                local.get 1
                                i64.const 0
                                i64.store offset=344
                                local.get 1
                                i64.const 0
                                i64.store offset=336
                                local.get 1
                                i64.const 0
                                i64.store offset=328
                                local.get 1
                                i64.const 0
                                i64.store offset=320
                                local.get 1
                                i32.const 480
                                i32.add
                                i32.const 0
                                i32.const 80
                                memory.fill
                                i32.const 1049732
                                i32.load
                                local.tee 12
                                i32.const 3
                                i32.const 2
                                i32.const 1
                                local.get 3
                                select
                                local.get 0
                                f64.const 0x0p+0 (;=0;)
                                f64.ne
                                select
                                local.tee 2
                                i32.const 1
                                i32.sub
                                local.tee 11
                                i32.add
                                local.set 5
                                local.get 4
                                i32.const 20
                                i32.shr_u
                                i32.const 1046
                                i32.sub
                                local.tee 4
                                i32.const 3
                                i32.sub
                                i32.const 24
                                i32.div_s
                                local.tee 3
                                i32.const 0
                                local.get 3
                                i32.const 0
                                i32.gt_s
                                select
                                local.tee 15
                                local.get 11
                                i32.sub
                                local.set 3
                                local.get 15
                                i32.const 2
                                i32.shl
                                local.get 2
                                i32.const 2
                                i32.shl
                                i32.sub
                                i32.const 1049748
                                i32.add
                                local.set 7
                                i32.const 0
                                local.set 2
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 2
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 3
                                  i32.const 0
                                  i32.lt_s
                                  if (result f64)  ;; label = @16
                                    f64.const 0x0p+0 (;=0;)
                                  else
                                    local.get 7
                                    i32.load
                                    f64.convert_i32_s
                                  end
                                  f64.store
                                  local.get 2
                                  local.get 5
                                  i32.lt_u
                                  local.tee 10
                                  if  ;; label = @16
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.set 7
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 2
                                    local.get 10
                                    i32.add
                                    local.tee 2
                                    local.get 5
                                    i32.le_u
                                    br_if 1 (;@15;)
                                  end
                                end
                                i32.const 0
                                local.set 3
                                loop  ;; label = @15
                                  local.get 3
                                  local.get 11
                                  i32.add
                                  local.set 5
                                  f64.const 0x0p+0 (;=0;)
                                  local.set 0
                                  i32.const 0
                                  local.set 2
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 0
                                      local.get 9
                                      local.get 2
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load
                                      local.get 1
                                      local.get 5
                                      local.get 2
                                      i32.sub
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load
                                      f64.mul
                                      f64.add
                                      local.set 0
                                      local.get 2
                                      local.get 11
                                      i32.ge_u
                                      br_if 0 (;@17;)
                                      local.get 2
                                      local.get 2
                                      local.get 11
                                      i32.lt_u
                                      i32.add
                                      local.tee 2
                                      local.get 11
                                      i32.le_u
                                      br_if 1 (;@16;)
                                    end
                                  end
                                  local.get 1
                                  i32.const 320
                                  i32.add
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 0
                                  f64.store
                                  local.get 3
                                  local.get 12
                                  i32.lt_u
                                  local.tee 2
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 3
                                    i32.add
                                    local.tee 3
                                    local.get 12
                                    i32.le_u
                                    br_if 1 (;@15;)
                                  end
                                end
                                f64.const inf (;=inf;)
                                f64.const 0x1p+1023 (;=8.98847e+307;)
                                local.get 4
                                local.get 15
                                i32.const -24
                                i32.mul
                                i32.add
                                local.tee 10
                                i32.const 24
                                i32.sub
                                local.tee 5
                                i32.const 2046
                                i32.gt_u
                                local.tee 18
                                select
                                f64.const 0x0p+0 (;=0;)
                                f64.const 0x1p-969 (;=2.00417e-292;)
                                local.get 5
                                i32.const -1991
                                i32.lt_u
                                local.tee 19
                                select
                                f64.const 0x1p+0 (;=1;)
                                local.get 5
                                i32.const -1022
                                i32.lt_s
                                local.tee 20
                                select
                                local.get 5
                                i32.const 1023
                                i32.gt_s
                                local.tee 21
                                select
                                i32.const 3069
                                local.get 5
                                local.get 5
                                i32.const 3069
                                i32.ge_u
                                select
                                i32.const 2046
                                i32.sub
                                local.get 10
                                i32.const 1047
                                i32.sub
                                local.get 18
                                select
                                local.tee 24
                                i32.const -2960
                                local.get 5
                                local.get 5
                                i32.const -2960
                                i32.le_u
                                select
                                i32.const 1938
                                i32.add
                                local.get 10
                                i32.const 945
                                i32.add
                                local.get 19
                                select
                                local.tee 25
                                local.get 5
                                local.get 20
                                select
                                local.get 21
                                select
                                i32.const 1023
                                i32.add
                                i64.extend_i32_u
                                i64.const 52
                                i64.shl
                                f64.reinterpret_i64
                                f64.mul
                                local.set 31
                                local.get 12
                                i32.const 2
                                i32.shl
                                local.get 1
                                i32.add
                                i32.const 476
                                i32.add
                                local.set 17
                                i32.const 47
                                local.get 10
                                i32.sub
                                i32.const 31
                                i32.and
                                local.set 26
                                i32.const 48
                                local.get 10
                                i32.sub
                                i32.const 31
                                i32.and
                                local.set 22
                                local.get 5
                                i32.const 0
                                i32.gt_s
                                local.set 23
                                local.get 5
                                i32.const 1
                                i32.sub
                                local.set 27
                                local.get 12
                                local.set 3
                                block  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 1
                                    i32.const 320
                                    i32.add
                                    local.get 3
                                    local.tee 4
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    f64.load
                                    local.set 0
                                    block  ;; label = @17
                                      local.get 4
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const 480
                                      i32.add
                                      local.set 8
                                      local.get 4
                                      local.set 2
                                      loop  ;; label = @18
                                        local.get 8
                                        local.get 0
                                        local.get 0
                                        f64.const 0x1p-24 (;=5.96046e-08;)
                                        f64.mul
                                        i32.trunc_sat_f64_s
                                        f64.convert_i32_s
                                        local.tee 0
                                        f64.const -0x1p+24 (;=-1.67772e+07;)
                                        f64.mul
                                        f64.add
                                        i32.trunc_sat_f64_s
                                        i32.store
                                        local.get 2
                                        i32.const 3
                                        i32.shl
                                        local.get 1
                                        i32.add
                                        i32.const 312
                                        i32.add
                                        f64.load
                                        local.get 0
                                        f64.add
                                        local.set 0
                                        local.get 2
                                        i32.const 1
                                        i32.eq
                                        local.tee 3
                                        br_if 1 (;@17;)
                                        local.get 8
                                        i32.const 4
                                        i32.add
                                        local.set 8
                                        i32.const 1
                                        local.get 2
                                        i32.const 1
                                        i32.sub
                                        local.get 3
                                        select
                                        local.tee 2
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    block (result i32)  ;; label = @17
                                      block  ;; label = @18
                                        local.get 21
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 20
                                          br_if 1 (;@18;)
                                          local.get 5
                                          br 2 (;@17;)
                                        end
                                        local.get 0
                                        f64.const 0x1p+1023 (;=8.98847e+307;)
                                        f64.mul
                                        local.tee 0
                                        f64.const 0x1p+1023 (;=8.98847e+307;)
                                        f64.mul
                                        local.get 0
                                        local.get 18
                                        select
                                        local.set 0
                                        local.get 24
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      f64.const 0x1p-969 (;=2.00417e-292;)
                                      f64.mul
                                      local.tee 0
                                      f64.const 0x1p-969 (;=2.00417e-292;)
                                      f64.mul
                                      local.get 0
                                      local.get 19
                                      select
                                      local.set 0
                                      local.get 25
                                    end
                                    local.set 3
                                    local.get 0
                                    local.get 3
                                    i32.const 1023
                                    i32.add
                                    i64.extend_i32_u
                                    i64.const 52
                                    i64.shl
                                    f64.reinterpret_i64
                                    f64.mul
                                    local.tee 0
                                    local.get 0
                                    f64.const 0x1p-3 (;=0.125;)
                                    f64.mul
                                    f64.floor
                                    f64.const -0x1p+3 (;=-8;)
                                    f64.mul
                                    f64.add
                                    local.tee 0
                                    local.get 0
                                    i32.trunc_sat_f64_s
                                    local.tee 16
                                    f64.convert_i32_s
                                    f64.sub
                                    local.set 0
                                    block (result i32)  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block (result i32)  ;; label = @21
                                              local.get 23
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 5
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  i32.const 2
                                                  i32.shl
                                                  local.get 1
                                                  i32.add
                                                  i32.const 476
                                                  i32.add
                                                  i32.load
                                                  i32.const 23
                                                  i32.shr_s
                                                  br 2 (;@21;)
                                                end
                                                i32.const 2
                                                local.set 13
                                                i32.const 0
                                                local.get 0
                                                f64.const 0x1p-1 (;=0.5;)
                                                f64.ge
                                                i32.eqz
                                                br_if 5 (;@17;)
                                                drop
                                                br 2 (;@20;)
                                              end
                                              local.get 4
                                              i32.const 2
                                              i32.shl
                                              local.get 1
                                              i32.add
                                              i32.const 476
                                              i32.add
                                              local.tee 3
                                              local.get 3
                                              i32.load
                                              local.tee 3
                                              local.get 3
                                              local.get 22
                                              i32.shr_s
                                              local.tee 3
                                              local.get 22
                                              i32.shl
                                              i32.sub
                                              local.tee 2
                                              i32.store
                                              local.get 3
                                              local.get 16
                                              i32.add
                                              local.set 16
                                              local.get 2
                                              local.get 26
                                              i32.shr_s
                                            end
                                            local.tee 13
                                            i32.const 0
                                            i32.le_s
                                            br_if 1 (;@19;)
                                          end
                                          i32.const 1
                                          local.set 8
                                          block  ;; label = @20
                                            local.get 4
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            local.set 3
                                            i32.const 0
                                            local.set 7
                                            local.get 4
                                            i32.const 1
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 4
                                              i32.const 1
                                              i32.and
                                              local.get 4
                                              i32.const 30
                                              i32.and
                                              local.set 29
                                              local.get 1
                                              i32.const 480
                                              i32.add
                                              local.set 2
                                              loop  ;; label = @22
                                                local.get 2
                                                i32.load
                                                local.set 8
                                                block (result i32)  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 2
                                                    local.get 7
                                                    if (result i32)  ;; label = @25
                                                      i32.const 16777215
                                                    else
                                                      local.get 8
                                                      i32.eqz
                                                      br_if 1 (;@24;)
                                                      i32.const 16777216
                                                    end
                                                    local.get 8
                                                    i32.sub
                                                    i32.store
                                                    i32.const 0
                                                    br 1 (;@23;)
                                                  end
                                                  i32.const 1
                                                end
                                                local.set 8
                                                local.get 2
                                                i32.const 4
                                                i32.add
                                                local.tee 30
                                                i32.load
                                                local.set 7
                                                block (result i32)  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 30
                                                    local.get 8
                                                    if (result i32)  ;; label = @25
                                                      local.get 7
                                                      i32.eqz
                                                      br_if 1 (;@24;)
                                                      i32.const 16777216
                                                    else
                                                      i32.const 16777215
                                                    end
                                                    local.get 7
                                                    i32.sub
                                                    i32.store
                                                    i32.const 0
                                                    local.set 8
                                                    i32.const 1
                                                    br 1 (;@23;)
                                                  end
                                                  i32.const 1
                                                  local.set 8
                                                  i32.const 0
                                                end
                                                local.set 7
                                                local.get 2
                                                i32.const 8
                                                i32.add
                                                local.set 2
                                                local.get 29
                                                local.get 3
                                                i32.const 2
                                                i32.add
                                                local.tee 3
                                                i32.ne
                                                br_if 0 (;@22;)
                                              end
                                              i32.eqz
                                              br_if 1 (;@20;)
                                            end
                                            local.get 1
                                            i32.const 480
                                            i32.add
                                            local.get 3
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            local.tee 2
                                            i32.load
                                            local.set 3
                                            local.get 2
                                            local.get 7
                                            if (result i32)  ;; label = @21
                                              i32.const 16777215
                                            else
                                              i32.const 1
                                              local.set 8
                                              local.get 3
                                              i32.eqz
                                              br_if 1 (;@20;)
                                              i32.const 16777216
                                            end
                                            local.get 3
                                            i32.sub
                                            i32.store
                                            i32.const 0
                                            local.set 8
                                          end
                                          block  ;; label = @20
                                            local.get 23
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            i32.const 8388607
                                            local.set 2
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 27
                                                br_table 1 (;@21;) 0 (;@22;) 2 (;@20;)
                                              end
                                              i32.const 4194303
                                              local.set 2
                                            end
                                            local.get 4
                                            i32.const 2
                                            i32.shl
                                            local.get 1
                                            i32.add
                                            i32.const 476
                                            i32.add
                                            local.tee 3
                                            local.get 3
                                            i32.load
                                            local.get 2
                                            i32.and
                                            i32.store
                                          end
                                          local.get 16
                                          i32.const 1
                                          i32.add
                                          local.set 16
                                          local.get 13
                                          i32.const 2
                                          i32.eq
                                          br_if 1 (;@18;)
                                        end
                                        local.get 13
                                        br 1 (;@17;)
                                      end
                                      f64.const 0x1p+0 (;=1;)
                                      local.get 0
                                      f64.sub
                                      local.tee 0
                                      local.get 0
                                      local.get 31
                                      f64.sub
                                      local.get 8
                                      select
                                      local.set 0
                                      i32.const 2
                                    end
                                    local.set 13
                                    local.get 0
                                    f64.const 0x0p+0 (;=0;)
                                    f64.eq
                                    if  ;; label = @17
                                      local.get 17
                                      local.set 2
                                      local.get 4
                                      local.set 3
                                      block  ;; label = @18
                                        local.get 12
                                        local.get 4
                                        i32.const 1
                                        i32.sub
                                        local.tee 8
                                        i32.gt_u
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 7
                                        loop  ;; label = @19
                                          block  ;; label = @20
                                            local.get 1
                                            i32.const 480
                                            i32.add
                                            local.get 8
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            i32.load
                                            local.get 7
                                            i32.or
                                            local.set 7
                                            local.get 8
                                            local.get 12
                                            i32.le_u
                                            br_if 0 (;@20;)
                                            local.get 12
                                            local.get 8
                                            local.get 8
                                            local.get 12
                                            i32.gt_u
                                            i32.sub
                                            local.tee 8
                                            i32.le_u
                                            br_if 1 (;@19;)
                                          end
                                        end
                                        local.get 4
                                        local.set 3
                                        local.get 7
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 4
                                        i32.const 2
                                        i32.shl
                                        local.get 1
                                        i32.add
                                        i32.const 476
                                        i32.add
                                        local.set 2
                                        loop  ;; label = @19
                                          local.get 4
                                          i32.const 1
                                          i32.sub
                                          local.set 4
                                          local.get 5
                                          i32.const 24
                                          i32.sub
                                          local.set 5
                                          local.get 2
                                          i32.load
                                          local.get 2
                                          i32.const 4
                                          i32.sub
                                          local.set 2
                                          i32.eqz
                                          br_if 0 (;@19;)
                                        end
                                        br 3 (;@15;)
                                      end
                                      loop  ;; label = @18
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.set 3
                                        local.get 2
                                        i32.load
                                        local.get 2
                                        i32.const 4
                                        i32.sub
                                        local.set 2
                                        i32.eqz
                                        br_if 0 (;@18;)
                                      end
                                      local.get 3
                                      local.get 4
                                      i32.le_u
                                      br_if 1 (;@16;)
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.set 7
                                      loop  ;; label = @18
                                        local.get 1
                                        local.get 7
                                        local.get 11
                                        i32.add
                                        local.tee 4
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.get 7
                                        local.get 15
                                        i32.add
                                        i32.const 2
                                        i32.shl
                                        i32.load offset=1049744
                                        f64.convert_i32_s
                                        f64.store
                                        i32.const 0
                                        local.set 2
                                        f64.const 0x0p+0 (;=0;)
                                        local.set 0
                                        loop  ;; label = @19
                                          block  ;; label = @20
                                            local.get 0
                                            local.get 9
                                            local.get 2
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            f64.load
                                            local.get 1
                                            local.get 4
                                            local.get 2
                                            i32.sub
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            f64.load
                                            f64.mul
                                            f64.add
                                            local.set 0
                                            local.get 2
                                            local.get 11
                                            i32.ge_u
                                            br_if 0 (;@20;)
                                            local.get 2
                                            local.get 2
                                            local.get 11
                                            i32.lt_u
                                            i32.add
                                            local.tee 2
                                            local.get 11
                                            i32.le_u
                                            br_if 1 (;@19;)
                                          end
                                        end
                                        local.get 1
                                        i32.const 320
                                        i32.add
                                        local.get 7
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.get 0
                                        f64.store
                                        local.get 3
                                        local.get 7
                                        i32.le_u
                                        br_if 2 (;@16;)
                                        local.get 7
                                        local.get 3
                                        local.get 7
                                        i32.gt_u
                                        i32.add
                                        local.tee 4
                                        local.set 7
                                        local.get 3
                                        local.get 4
                                        i32.ge_u
                                        br_if 0 (;@18;)
                                      end
                                      br 1 (;@16;)
                                    end
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        i32.const 0
                                        local.get 5
                                        i32.sub
                                        local.tee 2
                                        i32.const 1023
                                        i32.le_s
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const -1022
                                          i32.ge_s
                                          br_if 3 (;@16;)
                                          local.get 0
                                          f64.const 0x1p-969 (;=2.00417e-292;)
                                          f64.mul
                                          local.set 0
                                          local.get 2
                                          i32.const -1992
                                          i32.le_u
                                          br_if 1 (;@18;)
                                          i32.const 969
                                          local.get 5
                                          i32.sub
                                          local.set 2
                                          br 3 (;@16;)
                                        end
                                        local.get 0
                                        f64.const 0x1p+1023 (;=8.98847e+307;)
                                        f64.mul
                                        local.set 0
                                        local.get 2
                                        i32.const 2046
                                        i32.gt_u
                                        br_if 1 (;@17;)
                                        i32.const -1023
                                        local.get 5
                                        i32.sub
                                        local.set 2
                                        br 2 (;@16;)
                                      end
                                      local.get 0
                                      f64.const 0x1p-969 (;=2.00417e-292;)
                                      f64.mul
                                      local.set 0
                                      i32.const -2960
                                      local.get 2
                                      local.get 2
                                      i32.const -2960
                                      i32.le_u
                                      select
                                      i32.const 1938
                                      i32.add
                                      local.set 2
                                      br 1 (;@16;)
                                    end
                                    local.get 0
                                    f64.const 0x1p+1023 (;=8.98847e+307;)
                                    f64.mul
                                    local.set 0
                                    i32.const 3069
                                    local.get 2
                                    local.get 2
                                    i32.const 3069
                                    i32.ge_u
                                    select
                                    i32.const 2046
                                    i32.sub
                                    local.set 2
                                  end
                                  local.get 0
                                  local.get 2
                                  i32.const 1023
                                  i32.add
                                  i64.extend_i32_u
                                  i64.const 52
                                  i64.shl
                                  f64.reinterpret_i64
                                  f64.mul
                                  local.tee 0
                                  f64.const 0x1p+24 (;=1.67772e+07;)
                                  f64.ge
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 480
                                    i32.add
                                    local.get 4
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.get 0
                                    local.get 0
                                    f64.const 0x1p-24 (;=5.96046e-08;)
                                    f64.mul
                                    i32.trunc_sat_f64_s
                                    f64.convert_i32_s
                                    local.tee 0
                                    f64.const -0x1p+24 (;=-1.67772e+07;)
                                    f64.mul
                                    f64.add
                                    i32.trunc_sat_f64_s
                                    i32.store
                                    local.get 10
                                    local.set 5
                                    local.get 4
                                    i32.const 1
                                    i32.add
                                    local.set 4
                                  end
                                  local.get 1
                                  i32.const 480
                                  i32.add
                                  local.get 4
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.get 0
                                  i32.trunc_sat_f64_s
                                  i32.store
                                end
                                block (result f64)  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 5
                                      i32.const 1023
                                      i32.le_s
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const -1022
                                        i32.lt_s
                                        br_if 1 (;@17;)
                                        f64.const 0x1p+0 (;=1;)
                                        br 3 (;@15;)
                                      end
                                      local.get 5
                                      i32.const 2046
                                      i32.gt_u
                                      br_if 1 (;@16;)
                                      local.get 5
                                      i32.const 1023
                                      i32.sub
                                      local.set 5
                                      f64.const 0x1p+1023 (;=8.98847e+307;)
                                      br 2 (;@15;)
                                    end
                                    local.get 5
                                    i32.const -1992
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 5
                                      i32.const 969
                                      i32.add
                                      local.set 5
                                      f64.const 0x1p-969 (;=2.00417e-292;)
                                      br 2 (;@15;)
                                    end
                                    i32.const -2960
                                    local.get 5
                                    local.get 5
                                    i32.const -2960
                                    i32.le_u
                                    select
                                    i32.const 1938
                                    i32.add
                                    local.set 5
                                    f64.const 0x0p+0 (;=0;)
                                    br 1 (;@15;)
                                  end
                                  i32.const 3069
                                  local.get 5
                                  local.get 5
                                  i32.const 3069
                                  i32.ge_u
                                  select
                                  i32.const 2046
                                  i32.sub
                                  local.set 5
                                  f64.const inf (;=inf;)
                                end
                                local.get 5
                                i32.const 1023
                                i32.add
                                i64.extend_i32_u
                                i64.const 52
                                i64.shl
                                f64.reinterpret_i64
                                f64.mul
                                local.set 0
                                local.get 4
                                i32.const 1
                                i32.and
                                if (result i32)  ;; label = @15
                                  local.get 4
                                else
                                  local.get 1
                                  i32.const 320
                                  i32.add
                                  local.get 4
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 0
                                  local.get 1
                                  i32.const 480
                                  i32.add
                                  local.get 4
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  f64.convert_i32_s
                                  f64.mul
                                  f64.store
                                  local.get 0
                                  f64.const 0x1p-24 (;=5.96046e-08;)
                                  f64.mul
                                  local.set 0
                                  local.get 4
                                  i32.const 1
                                  i32.sub
                                end
                                local.set 5
                                local.get 4
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 3
                                  i32.shl
                                  local.get 1
                                  i32.add
                                  i32.const 312
                                  i32.add
                                  local.set 2
                                  local.get 5
                                  i32.const 2
                                  i32.shl
                                  local.get 1
                                  i32.add
                                  i32.const 476
                                  i32.add
                                  local.set 3
                                  loop  ;; label = @16
                                    local.get 2
                                    local.get 0
                                    f64.const 0x1p-24 (;=5.96046e-08;)
                                    f64.mul
                                    local.tee 31
                                    local.get 3
                                    i32.load
                                    f64.convert_i32_s
                                    f64.mul
                                    f64.store
                                    local.get 2
                                    i32.const 8
                                    i32.add
                                    local.get 0
                                    local.get 3
                                    i32.const 4
                                    i32.add
                                    i32.load
                                    f64.convert_i32_s
                                    f64.mul
                                    f64.store
                                    local.get 2
                                    i32.const 16
                                    i32.sub
                                    local.set 2
                                    local.get 3
                                    i32.const 8
                                    i32.sub
                                    local.set 3
                                    local.get 31
                                    f64.const 0x1p-24 (;=5.96046e-08;)
                                    f64.mul
                                    local.set 0
                                    local.get 5
                                    i32.const 1
                                    i32.ne
                                    local.get 5
                                    i32.const 2
                                    i32.sub
                                    local.set 5
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 4
                                i32.const 1
                                i32.add
                                local.set 17
                                local.get 1
                                i32.const 320
                                i32.add
                                local.get 4
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 8
                                local.get 4
                                local.set 2
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 12
                                      local.get 4
                                      local.get 2
                                      local.tee 5
                                      i32.sub
                                      local.tee 10
                                      local.get 10
                                      local.get 12
                                      i32.gt_u
                                      select
                                      local.tee 3
                                      i32.eqz
                                      if  ;; label = @18
                                        f64.const 0x0p+0 (;=0;)
                                        local.set 0
                                        i32.const 0
                                        local.set 3
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.tee 3
                                      i32.const 1
                                      i32.and
                                      local.get 3
                                      i32.const -2
                                      i32.and
                                      local.set 11
                                      f64.const 0x0p+0 (;=0;)
                                      local.set 0
                                      i32.const 0
                                      local.set 2
                                      i32.const 0
                                      local.set 3
                                      loop  ;; label = @18
                                        local.get 0
                                        local.get 2
                                        i32.const 1050008
                                        i32.add
                                        f64.load
                                        local.get 2
                                        local.get 8
                                        i32.add
                                        local.tee 15
                                        f64.load
                                        f64.mul
                                        f64.add
                                        local.get 2
                                        i32.const 1050016
                                        i32.add
                                        f64.load
                                        local.get 15
                                        i32.const 8
                                        i32.add
                                        f64.load
                                        f64.mul
                                        f64.add
                                        local.set 0
                                        local.get 2
                                        i32.const 16
                                        i32.add
                                        local.set 2
                                        local.get 11
                                        local.get 3
                                        i32.const 2
                                        i32.add
                                        local.tee 3
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 0
                                    local.get 3
                                    i32.const 3
                                    i32.shl
                                    f64.load offset=1050008
                                    local.get 1
                                    i32.const 320
                                    i32.add
                                    local.get 3
                                    local.get 5
                                    i32.add
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    f64.load
                                    f64.mul
                                    f64.add
                                    local.set 0
                                  end
                                  local.get 1
                                  i32.const 160
                                  i32.add
                                  local.get 10
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 0
                                  f64.store
                                  local.get 8
                                  i32.const 8
                                  i32.sub
                                  local.set 8
                                  local.get 5
                                  i32.const 1
                                  i32.sub
                                  local.set 2
                                  local.get 5
                                  br_if 0 (;@15;)
                                end
                                block  ;; label = @15
                                  local.get 17
                                  i32.const 3
                                  i32.and
                                  local.tee 5
                                  i32.eqz
                                  if  ;; label = @16
                                    f64.const 0x0p+0 (;=0;)
                                    local.set 0
                                    local.get 4
                                    local.set 3
                                    br 1 (;@15;)
                                  end
                                  local.get 1
                                  i32.const 160
                                  i32.add
                                  local.get 4
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 2
                                  f64.const 0x0p+0 (;=0;)
                                  local.set 0
                                  local.get 4
                                  local.set 3
                                  loop  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.sub
                                    local.set 3
                                    local.get 0
                                    local.get 2
                                    f64.load
                                    f64.add
                                    local.set 0
                                    local.get 2
                                    i32.const 8
                                    i32.sub
                                    local.set 2
                                    local.get 5
                                    i32.const 1
                                    i32.sub
                                    local.tee 5
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 4
                                i32.const 3
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  local.get 1
                                  i32.add
                                  i32.const 136
                                  i32.add
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 0
                                    local.get 2
                                    i32.const 24
                                    i32.add
                                    f64.load
                                    f64.add
                                    local.get 2
                                    i32.const 16
                                    i32.add
                                    f64.load
                                    f64.add
                                    local.get 2
                                    i32.const 8
                                    i32.add
                                    f64.load
                                    f64.add
                                    local.get 2
                                    f64.load
                                    f64.add
                                    local.set 0
                                    local.get 2
                                    i32.const 32
                                    i32.sub
                                    local.set 2
                                    local.get 3
                                    i32.const 3
                                    i32.ne
                                    local.get 3
                                    i32.const 4
                                    i32.sub
                                    local.set 3
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 9
                                i32.const 24
                                i32.add
                                local.tee 3
                                local.get 0
                                f64.neg
                                local.get 0
                                local.get 13
                                select
                                f64.store
                                local.get 1
                                f64.load offset=160
                                local.get 0
                                f64.sub
                                local.set 0
                                block  ;; label = @15
                                  local.get 4
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 1
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    i32.const 160
                                    i32.add
                                    local.get 2
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    f64.load
                                    f64.add
                                    local.set 0
                                    local.get 2
                                    local.get 4
                                    i32.ge_u
                                    br_if 1 (;@15;)
                                    local.get 2
                                    local.get 2
                                    local.get 4
                                    i32.lt_u
                                    i32.add
                                    local.tee 2
                                    local.get 4
                                    i32.le_u
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 3
                                local.get 0
                                f64.neg
                                local.get 0
                                local.get 13
                                select
                                f64.store offset=8
                                local.get 1
                                i32.const 560
                                i32.add
                                global.set 0
                                local.get 16
                                i32.const 7
                                i32.and
                                local.set 4
                                local.get 35
                                i64.const 0
                                i64.lt_s
                                br_if 2 (;@12;)
                                local.get 6
                                local.get 4
                                i32.store offset=8
                                local.get 6
                                local.get 9
                                f64.load offset=32
                                f64.store offset=16
                                local.get 6
                                local.get 9
                                f64.load offset=24
                                f64.store
                                br 6 (;@8;)
                              end
                              block  ;; label = @14
                                local.get 4
                                i32.const 20
                                i32.shr_u
                                local.tee 4
                                local.get 0
                                local.get 0
                                f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
                                f64.mul
                                f64.const 0x1.8p+52 (;=6.7554e+15;)
                                f64.add
                                f64.const -0x1.8p+52 (;=-6.7554e+15;)
                                f64.add
                                local.tee 33
                                f64.const -0x1.921fb544p+0 (;=-1.5708;)
                                f64.mul
                                f64.add
                                local.tee 0
                                local.get 33
                                f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
                                f64.mul
                                local.tee 34
                                f64.sub
                                local.tee 32
                                i64.reinterpret_f64
                                i64.const 52
                                i64.shr_u
                                i32.wrap_i64
                                i32.const 2047
                                i32.and
                                i32.sub
                                i32.const 17
                                i32.lt_s
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 0
                                local.get 33
                                f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
                                f64.mul
                                local.tee 32
                                f64.sub
                                local.tee 31
                                local.get 33
                                f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
                                f64.mul
                                local.get 0
                                local.get 31
                                f64.sub
                                local.get 32
                                f64.sub
                                f64.sub
                                local.tee 34
                                f64.sub
                                local.tee 32
                                i64.reinterpret_f64
                                i64.const 52
                                i64.shr_u
                                i32.wrap_i64
                                i32.const 2047
                                i32.and
                                i32.sub
                                i32.const 50
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 31
                                  local.set 0
                                  br 1 (;@14;)
                                end
                                local.get 31
                                local.get 33
                                f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
                                f64.mul
                                local.tee 32
                                f64.sub
                                local.tee 0
                                local.get 33
                                f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
                                f64.mul
                                local.get 31
                                local.get 0
                                f64.sub
                                local.get 32
                                f64.sub
                                f64.sub
                                local.tee 34
                                f64.sub
                                local.set 32
                              end
                              local.get 6
                              local.get 32
                              f64.store
                              local.get 6
                              local.get 33
                              i32.trunc_sat_f64_s
                              i32.store offset=8
                              local.get 6
                              local.get 0
                              local.get 32
                              f64.sub
                              local.get 34
                              f64.sub
                              f64.store offset=16
                              br 5 (;@8;)
                            end
                            local.get 6
                            i32.const 0
                            i32.store offset=8
                            local.get 6
                            local.get 0
                            local.get 0
                            f64.sub
                            local.tee 0
                            f64.store offset=16
                            local.get 6
                            local.get 0
                            f64.store
                            br 4 (;@8;)
                          end
                          local.get 6
                          i32.const 0
                          local.get 4
                          i32.sub
                          i32.store offset=8
                          local.get 6
                          local.get 9
                          f64.load offset=32
                          f64.neg
                          f64.store offset=16
                          local.get 6
                          local.get 9
                          f64.load offset=24
                          f64.neg
                          f64.store
                          br 3 (;@8;)
                        end
                        local.get 4
                        i32.const 1075183037
                        i32.ge_u
                        if  ;; label = @11
                          local.get 4
                          i32.const 1075388923
                          i32.eq
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              local.get 0
                              f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
                              f64.mul
                              f64.const 0x1.8p+52 (;=6.7554e+15;)
                              f64.add
                              f64.const -0x1.8p+52 (;=-6.7554e+15;)
                              f64.add
                              local.tee 33
                              f64.const -0x1.921fb544p+0 (;=-1.5708;)
                              f64.mul
                              f64.add
                              local.tee 0
                              local.get 33
                              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
                              f64.mul
                              local.tee 34
                              f64.sub
                              local.tee 32
                              i64.reinterpret_f64
                              i64.const 9218868437227405312
                              i64.and
                              i64.const 4544132024016830463
                              i64.gt_u
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 33
                              f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
                              f64.mul
                              local.tee 32
                              f64.sub
                              local.tee 31
                              local.get 33
                              f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
                              f64.mul
                              local.get 0
                              local.get 31
                              f64.sub
                              local.get 32
                              f64.sub
                              f64.sub
                              local.tee 34
                              f64.sub
                              local.tee 32
                              i64.reinterpret_f64
                              i64.const 9151314442816847872
                              i64.and
                              i64.const 4395513236313604095
                              i64.gt_u
                              if  ;; label = @14
                                local.get 31
                                local.set 0
                                br 1 (;@13;)
                              end
                              local.get 31
                              local.get 33
                              f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
                              f64.mul
                              local.tee 32
                              f64.sub
                              local.tee 0
                              local.get 33
                              f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
                              f64.mul
                              local.get 31
                              local.get 0
                              f64.sub
                              local.get 32
                              f64.sub
                              f64.sub
                              local.tee 34
                              f64.sub
                              local.set 32
                            end
                            local.get 6
                            local.get 32
                            f64.store
                            local.get 6
                            local.get 33
                            i32.trunc_sat_f64_s
                            i32.store offset=8
                            local.get 6
                            local.get 0
                            local.get 32
                            f64.sub
                            local.get 34
                            f64.sub
                            f64.store offset=16
                            br 4 (;@8;)
                          end
                          local.get 35
                          i64.const 0
                          i64.ge_s
                          if  ;; label = @12
                            local.get 6
                            i32.const 4
                            i32.store offset=8
                            local.get 6
                            local.get 0
                            f64.const -0x1.921fb544p+2 (;=-6.28319;)
                            f64.add
                            local.tee 0
                            f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
                            f64.add
                            local.tee 31
                            f64.store
                            local.get 6
                            local.get 0
                            local.get 31
                            f64.sub
                            f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
                            f64.add
                            f64.store offset=16
                            br 4 (;@8;)
                          end
                          local.get 6
                          i32.const -4
                          i32.store offset=8
                          local.get 6
                          local.get 0
                          f64.const 0x1.921fb544p+2 (;=6.28319;)
                          f64.add
                          local.tee 0
                          f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
                          f64.add
                          local.tee 31
                          f64.store
                          local.get 6
                          local.get 0
                          local.get 31
                          f64.sub
                          f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
                          f64.add
                          f64.store offset=16
                          br 3 (;@8;)
                        end
                        local.get 4
                        i32.const 1074977148
                        i32.eq
                        br_if 1 (;@9;)
                        local.get 35
                        i64.const 0
                        i64.ge_s
                        if  ;; label = @11
                          local.get 6
                          i32.const 3
                          i32.store offset=8
                          local.get 6
                          local.get 0
                          f64.const -0x1.2d97c7f3p+2 (;=-4.71239;)
                          f64.add
                          local.tee 0
                          f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                          f64.add
                          local.tee 31
                          f64.store
                          local.get 6
                          local.get 0
                          local.get 31
                          f64.sub
                          f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                          f64.add
                          f64.store offset=16
                          br 3 (;@8;)
                        end
                        local.get 6
                        i32.const -3
                        i32.store offset=8
                        local.get 6
                        local.get 0
                        f64.const 0x1.2d97c7f3p+2 (;=4.71239;)
                        f64.add
                        local.tee 0
                        f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
                        f64.add
                        local.tee 31
                        f64.store
                        local.get 6
                        local.get 0
                        local.get 31
                        f64.sub
                        f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
                        f64.add
                        f64.store offset=16
                        br 2 (;@8;)
                      end
                      local.get 3
                      i32.const 1048575
                      i32.and
                      i32.const 598523
                      i32.ne
                      if  ;; label = @10
                        local.get 4
                        i32.const 1073928573
                        i32.ge_u
                        if  ;; label = @11
                          local.get 35
                          i64.const 0
                          i64.ge_s
                          if  ;; label = @12
                            local.get 6
                            i32.const 2
                            i32.store offset=8
                            local.get 6
                            local.get 0
                            f64.const -0x1.921fb544p+1 (;=-3.14159;)
                            f64.add
                            local.tee 0
                            f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
                            f64.add
                            local.tee 31
                            f64.store
                            local.get 6
                            local.get 0
                            local.get 31
                            f64.sub
                            f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
                            f64.add
                            f64.store offset=16
                            br 4 (;@8;)
                          end
                          local.get 6
                          i32.const -2
                          i32.store offset=8
                          local.get 6
                          local.get 0
                          f64.const 0x1.921fb544p+1 (;=3.14159;)
                          f64.add
                          local.tee 0
                          f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
                          f64.add
                          local.tee 31
                          f64.store
                          local.get 6
                          local.get 0
                          local.get 31
                          f64.sub
                          f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
                          f64.add
                          f64.store offset=16
                          br 3 (;@8;)
                        end
                        local.get 35
                        i64.const 0
                        i64.lt_s
                        if  ;; label = @11
                          local.get 6
                          i32.const -1
                          i32.store offset=8
                          local.get 6
                          local.get 0
                          f64.const 0x1.921fb544p+0 (;=1.5708;)
                          f64.add
                          local.tee 0
                          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
                          f64.add
                          local.tee 31
                          f64.store
                          local.get 6
                          local.get 0
                          local.get 31
                          f64.sub
                          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
                          f64.add
                          f64.store offset=16
                          br 3 (;@8;)
                        end
                        local.get 6
                        i32.const 1
                        i32.store offset=8
                        local.get 6
                        local.get 0
                        f64.const -0x1.921fb544p+0 (;=-1.5708;)
                        f64.add
                        local.tee 0
                        f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                        f64.add
                        local.tee 31
                        f64.store
                        local.get 6
                        local.get 0
                        local.get 31
                        f64.sub
                        f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                        f64.add
                        f64.store offset=16
                        br 2 (;@8;)
                      end
                      block  ;; label = @10
                        local.get 4
                        i32.const 20
                        i32.shr_u
                        local.tee 4
                        local.get 0
                        local.get 0
                        f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
                        f64.mul
                        f64.const 0x1.8p+52 (;=6.7554e+15;)
                        f64.add
                        f64.const -0x1.8p+52 (;=-6.7554e+15;)
                        f64.add
                        local.tee 33
                        f64.const -0x1.921fb544p+0 (;=-1.5708;)
                        f64.mul
                        f64.add
                        local.tee 0
                        local.get 33
                        f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
                        f64.mul
                        local.tee 34
                        f64.sub
                        local.tee 32
                        i64.reinterpret_f64
                        i64.const 52
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 2047
                        i32.and
                        i32.sub
                        i32.const 17
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 0
                        local.get 33
                        f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
                        f64.mul
                        local.tee 32
                        f64.sub
                        local.tee 31
                        local.get 33
                        f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
                        f64.mul
                        local.get 0
                        local.get 31
                        f64.sub
                        local.get 32
                        f64.sub
                        f64.sub
                        local.tee 34
                        f64.sub
                        local.tee 32
                        i64.reinterpret_f64
                        i64.const 52
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 2047
                        i32.and
                        i32.sub
                        i32.const 50
                        i32.lt_s
                        if  ;; label = @11
                          local.get 31
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 31
                        local.get 33
                        f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
                        f64.mul
                        local.tee 32
                        f64.sub
                        local.tee 0
                        local.get 33
                        f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
                        f64.mul
                        local.get 31
                        local.get 0
                        f64.sub
                        local.get 32
                        f64.sub
                        f64.sub
                        local.tee 34
                        f64.sub
                        local.set 32
                      end
                      local.get 6
                      local.get 32
                      f64.store
                      local.get 6
                      local.get 33
                      i32.trunc_sat_f64_s
                      i32.store offset=8
                      local.get 6
                      local.get 0
                      local.get 32
                      f64.sub
                      local.get 34
                      f64.sub
                      f64.store offset=16
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 0
                      local.get 0
                      f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
                      f64.mul
                      f64.const 0x1.8p+52 (;=6.7554e+15;)
                      f64.add
                      f64.const -0x1.8p+52 (;=-6.7554e+15;)
                      f64.add
                      local.tee 33
                      f64.const -0x1.921fb544p+0 (;=-1.5708;)
                      f64.mul
                      f64.add
                      local.tee 0
                      local.get 33
                      f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
                      f64.mul
                      local.tee 34
                      f64.sub
                      local.tee 32
                      i64.reinterpret_f64
                      i64.const 9218868437227405312
                      i64.and
                      i64.const 4544132024016830463
                      i64.gt_u
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 33
                      f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
                      f64.mul
                      local.tee 32
                      f64.sub
                      local.tee 31
                      local.get 33
                      f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
                      f64.mul
                      local.get 0
                      local.get 31
                      f64.sub
                      local.get 32
                      f64.sub
                      f64.sub
                      local.tee 34
                      f64.sub
                      local.tee 32
                      i64.reinterpret_f64
                      i64.const 9151314442816847872
                      i64.and
                      i64.const 4395513236313604095
                      i64.gt_u
                      if  ;; label = @10
                        local.get 31
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 31
                      local.get 33
                      f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
                      f64.mul
                      local.tee 32
                      f64.sub
                      local.tee 0
                      local.get 33
                      f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
                      f64.mul
                      local.get 31
                      local.get 0
                      f64.sub
                      local.get 32
                      f64.sub
                      f64.sub
                      local.tee 34
                      f64.sub
                      local.set 32
                    end
                    local.get 6
                    local.get 32
                    f64.store
                    local.get 6
                    local.get 33
                    i32.trunc_sat_f64_s
                    i32.store offset=8
                    local.get 6
                    local.get 0
                    local.get 32
                    f64.sub
                    local.get 34
                    f64.sub
                    f64.store offset=16
                  end
                  local.get 9
                  i32.const 48
                  i32.add
                  global.set 0
                  local.get 14
                  f64.load offset=24
                  local.set 32
                  local.get 14
                  f64.load offset=8
                  local.tee 31
                  local.get 31
                  f64.mul
                  local.set 0
                  local.get 14
                  i32.load offset=16
                  i32.const 3
                  i32.and
                  i32.const 1
                  i32.sub
                  br_table 4 (;@3;) 5 (;@2;) 2 (;@5;) 3 (;@4;)
                end
                local.get 0
                i32.trunc_sat_f64_s
                i32.eqz
                if  ;; label = @7
                  f64.const 0x1p+0 (;=1;)
                  local.get 4
                  i32.const 1044816030
                  i32.lt_u
                  br_if 6 (;@1;)
                  drop
                end
                f64.const 0x1p+0 (;=1;)
                local.get 0
                local.get 0
                f64.mul
                local.tee 31
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                local.tee 32
                f64.sub
                local.tee 34
                f64.const 0x1p+0 (;=1;)
                local.get 34
                f64.sub
                local.get 32
                f64.sub
                local.get 31
                local.get 31
                local.get 31
                local.get 31
                f64.const 0x1.a01a019cb159p-16 (;=2.48016e-05;)
                f64.mul
                f64.const -0x1.6c16c16c15177p-10 (;=-0.00138889;)
                f64.add
                f64.mul
                f64.const 0x1.555555555554cp-5 (;=0.0416667;)
                f64.add
                f64.mul
                local.get 31
                local.get 31
                f64.mul
                local.tee 32
                local.get 32
                f64.mul
                local.get 31
                local.get 31
                f64.const -0x1.8fae9be8838d4p-37 (;=-1.13596e-11;)
                f64.mul
                f64.const 0x1.1ee9ebdb4b1c4p-29 (;=2.08757e-09;)
                f64.add
                f64.mul
                f64.const -0x1.27e4f809c52adp-22 (;=-2.75573e-07;)
                f64.add
                f64.mul
                f64.add
                f64.mul
                local.get 0
                f64.const -0x0p+0 (;=-0;)
                f64.mul
                f64.add
                f64.add
                f64.add
                br 5 (;@1;)
              end
              local.get 0
              local.get 0
              f64.sub
              br 4 (;@1;)
            end
            local.get 31
            local.get 31
            local.get 0
            f64.mul
            local.tee 31
            f64.const 0x1.5555555555549p-3 (;=0.166667;)
            f64.mul
            local.get 0
            local.get 32
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.get 31
            local.get 0
            local.get 0
            local.get 0
            f64.mul
            f64.mul
            local.get 0
            f64.const 0x1.5d93a5acfd57cp-33 (;=1.58969e-10;)
            f64.mul
            f64.const -0x1.ae5e68a2b9cebp-26 (;=-2.50508e-08;)
            f64.add
            f64.mul
            local.get 0
            local.get 0
            f64.const 0x1.71de357b1fe7dp-19 (;=2.75573e-06;)
            f64.mul
            f64.const -0x1.a01a019c161d5p-13 (;=-0.000198413;)
            f64.add
            f64.mul
            f64.const 0x1.111111110f8a6p-7 (;=0.00833333;)
            f64.add
            f64.add
            f64.mul
            f64.sub
            f64.mul
            local.get 32
            f64.sub
            f64.add
            f64.sub
            br 3 (;@1;)
          end
          f64.const 0x1p+0 (;=1;)
          local.get 0
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          local.tee 34
          f64.sub
          local.tee 33
          f64.const 0x1p+0 (;=1;)
          local.get 33
          f64.sub
          local.get 34
          f64.sub
          local.get 0
          local.get 0
          local.get 0
          local.get 0
          f64.const 0x1.a01a019cb159p-16 (;=2.48016e-05;)
          f64.mul
          f64.const -0x1.6c16c16c15177p-10 (;=-0.00138889;)
          f64.add
          f64.mul
          f64.const 0x1.555555555554cp-5 (;=0.0416667;)
          f64.add
          f64.mul
          local.get 0
          local.get 0
          f64.mul
          local.tee 34
          local.get 34
          f64.mul
          local.get 0
          local.get 0
          f64.const -0x1.8fae9be8838d4p-37 (;=-1.13596e-11;)
          f64.mul
          f64.const 0x1.1ee9ebdb4b1c4p-29 (;=2.08757e-09;)
          f64.add
          f64.mul
          f64.const -0x1.27e4f809c52adp-22 (;=-2.75573e-07;)
          f64.add
          f64.mul
          f64.add
          f64.mul
          local.get 31
          local.get 32
          f64.mul
          f64.sub
          f64.add
          f64.add
          br 2 (;@1;)
        end
        local.get 31
        local.get 31
        local.get 0
        f64.mul
        local.tee 31
        f64.const 0x1.5555555555549p-3 (;=0.166667;)
        f64.mul
        local.get 0
        local.get 32
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        local.get 31
        local.get 0
        local.get 0
        local.get 0
        f64.mul
        f64.mul
        local.get 0
        f64.const 0x1.5d93a5acfd57cp-33 (;=1.58969e-10;)
        f64.mul
        f64.const -0x1.ae5e68a2b9cebp-26 (;=-2.50508e-08;)
        f64.add
        f64.mul
        local.get 0
        local.get 0
        f64.const 0x1.71de357b1fe7dp-19 (;=2.75573e-06;)
        f64.mul
        f64.const -0x1.a01a019c161d5p-13 (;=-0.000198413;)
        f64.add
        f64.mul
        f64.const 0x1.111111110f8a6p-7 (;=0.00833333;)
        f64.add
        f64.add
        f64.mul
        f64.sub
        f64.mul
        local.get 32
        f64.sub
        f64.add
        f64.sub
        f64.neg
        br 1 (;@1;)
      end
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.tee 34
      f64.sub
      local.tee 33
      f64.const 0x1p+0 (;=1;)
      local.get 33
      f64.sub
      local.get 34
      f64.sub
      local.get 0
      local.get 0
      local.get 0
      local.get 0
      f64.const 0x1.a01a019cb159p-16 (;=2.48016e-05;)
      f64.mul
      f64.const -0x1.6c16c16c15177p-10 (;=-0.00138889;)
      f64.add
      f64.mul
      f64.const 0x1.555555555554cp-5 (;=0.0416667;)
      f64.add
      f64.mul
      local.get 0
      local.get 0
      f64.mul
      local.tee 34
      local.get 34
      f64.mul
      local.get 0
      local.get 0
      f64.const -0x1.8fae9be8838d4p-37 (;=-1.13596e-11;)
      f64.mul
      f64.const 0x1.1ee9ebdb4b1c4p-29 (;=2.08757e-09;)
      f64.add
      f64.mul
      f64.const -0x1.27e4f809c52adp-22 (;=-2.75573e-07;)
      f64.add
      f64.mul
      f64.add
      f64.mul
      local.get 31
      local.get 32
      f64.mul
      f64.sub
      f64.add
      f64.add
      f64.neg
    end
    local.get 14
    i32.const 32
    i32.add
    global.set 0)
  (func (;5;) (type 7) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load8_u
          local.tee 5
          br_if 1 (;@2;)
          i32.const 0
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        local.get 3
        i32.const 1
        i32.shr_u
        local.get 1
        i32.load offset=12
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=12
      local.set 10
      loop  ;; label = @2
        local.get 2
        i32.const 1
        i32.add
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.extend8_s
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 5
                  i32.const 255
                  i32.and
                  local.tee 8
                  i32.const 128
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 192
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 6
                  local.get 1
                  i32.store offset=4
                  local.get 6
                  local.get 0
                  i32.store
                  local.get 6
                  i64.const 1610612768
                  i64.store offset=8 align=4
                  local.get 3
                  local.get 7
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 2
                  i32.load
                  local.get 6
                  local.get 2
                  i32.load offset=4
                  call_indirect (type 1)
                  i32.eqz
                  br_if 2 (;@5;)
                  i32.const 1
                  br 6 (;@1;)
                end
                local.get 0
                local.get 4
                local.get 5
                i32.const 255
                i32.and
                local.tee 2
                local.get 10
                call_indirect (type 2)
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.add
                  local.set 2
                  br 4 (;@3;)
                end
                i32.const 1
                br 5 (;@1;)
              end
              local.get 0
              local.get 2
              i32.const 3
              i32.add
              local.tee 4
              local.get 2
              i32.load16_u offset=1 align=1
              local.tee 2
              local.get 10
              call_indirect (type 2)
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 4
                i32.add
                local.set 2
                br 3 (;@3;)
              end
              i32.const 1
              br 4 (;@1;)
            end
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 4
            local.set 2
            br 1 (;@3;)
          end
          i32.const 1610612768
          local.set 11
          local.get 5
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.load offset=1 align=1
            local.set 11
            local.get 2
            i32.const 5
            i32.add
            local.set 4
          end
          i32.const 0
          local.set 8
          block (result i32)  ;; label = @4
            local.get 5
            i32.const 2
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 9
              local.get 4
              br 1 (;@4;)
            end
            local.get 4
            i32.load16_u align=1
            local.set 9
            local.get 4
            i32.const 2
            i32.add
          end
          local.set 2
          local.get 5
          i32.const 4
          i32.and
          if (result i32)  ;; label = @4
            local.get 2
            i32.load16_u align=1
            local.set 8
            local.get 2
            i32.const 2
            i32.add
          else
            local.get 2
          end
          local.set 4
          local.get 5
          i32.const 8
          i32.and
          if (result i32)  ;; label = @4
            local.get 4
            i32.load16_u align=1
            local.set 7
            local.get 4
            i32.const 2
            i32.add
          else
            local.get 4
          end
          local.set 2
          local.get 5
          i32.const 16
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 9
            i32.const 3
            i32.shl
            i32.add
            i32.load16_u offset=4
            local.set 9
          end
          local.get 6
          local.get 5
          i32.const 32
          i32.and
          if (result i32)  ;; label = @4
            local.get 3
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            i32.load16_u offset=4
          else
            local.get 8
          end
          i32.store16 offset=14
          local.get 6
          local.get 9
          i32.store16 offset=12
          local.get 6
          local.get 11
          i32.store offset=8
          local.get 6
          local.get 1
          i32.store offset=4
          local.get 6
          local.get 0
          i32.store
          i32.const 1
          local.get 3
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.get 6
          local.get 4
          i32.load offset=4
          call_indirect (type 1)
          br_if 2 (;@1;)
          drop
          local.get 7
          i32.const 1
          i32.add
          local.set 7
        end
        local.get 2
        i32.load8_u
        local.tee 5
        br_if 0 (;@2;)
      end
      i32.const 0
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  (func (;6;) (type 0) (param i32 i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.add
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.tee 3
        local.get 1
        i32.add
        local.set 1
        local.get 0
        local.get 3
        i32.sub
        local.tee 0
        i32.const 1050564
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          i32.const 3
          i32.and
          i32.const 3
          i32.ne
          br_if 1 (;@2;)
          i32.const 1050556
          local.get 1
          i32.store
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const -2
          i32.and
          i32.store offset=4
          local.get 0
          local.get 1
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 2
          local.get 1
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        call 7
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 3
            i32.const 2
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 1050568
              i32.load
              i32.eq
              br_if 2 (;@3;)
              local.get 2
              i32.const 1050564
              i32.load
              i32.eq
              br_if 3 (;@2;)
              local.get 2
              local.get 3
              i32.const -8
              i32.and
              local.tee 2
              call 7
              local.get 0
              local.get 1
              local.get 2
              i32.add
              local.tee 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 1
              i32.add
              local.get 1
              i32.store
              local.get 0
              i32.const 1050564
              i32.load
              i32.ne
              br_if 1 (;@4;)
              i32.const 1050556
              local.get 1
              i32.store
              return
            end
            local.get 2
            local.get 3
            i32.const -2
            i32.and
            i32.store offset=4
            local.get 0
            local.get 1
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 0
            local.get 1
            i32.add
            local.get 1
            i32.store
          end
          local.get 1
          i32.const 256
          i32.ge_u
          if  ;; label = @4
            local.get 0
            local.get 1
            call 8
            return
          end
          block  ;; label = @4
            i32.const 1050548
            i32.load
            local.tee 2
            i32.const 1
            local.get 1
            i32.const 3
            i32.shr_u
            i32.shl
            local.tee 3
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 1050548
              local.get 2
              local.get 3
              i32.or
              i32.store
              local.get 1
              i32.const 248
              i32.and
              i32.const 1050284
              i32.add
              local.tee 1
              local.set 2
              br 1 (;@4;)
            end
            local.get 1
            i32.const 248
            i32.and
            local.tee 1
            i32.const 1050284
            i32.add
            local.set 2
            local.get 1
            i32.const 1050292
            i32.add
            i32.load
            local.set 1
          end
          local.get 2
          local.get 0
          i32.store offset=8
          local.get 1
          local.get 0
          i32.store offset=12
          local.get 0
          local.get 2
          i32.store offset=12
          local.get 0
          local.get 1
          i32.store offset=8
          return
        end
        i32.const 1050568
        local.get 0
        i32.store
        i32.const 1050560
        i32.const 1050560
        i32.load
        local.get 1
        i32.add
        local.tee 1
        i32.store
        local.get 0
        local.get 1
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        i32.const 1050564
        i32.load
        i32.ne
        br_if 1 (;@1;)
        i32.const 1050556
        i32.const 0
        i32.store
        i32.const 1050564
        i32.const 0
        i32.store
        return
      end
      i32.const 1050564
      local.get 0
      i32.store
      i32.const 1050556
      i32.const 1050556
      i32.load
      local.get 1
      i32.add
      local.tee 1
      i32.store
      local.get 0
      local.get 1
      i32.const 1
      i32.or
      i32.store offset=4
      local.get 0
      local.get 1
      i32.add
      local.get 1
      i32.store
    end)
  (func (;7;) (type 0) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 256
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load offset=24
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 2
                i32.eq
                if  ;; label = @7
                  local.get 0
                  i32.const 20
                  i32.const 16
                  local.get 0
                  i32.load offset=20
                  local.tee 2
                  select
                  i32.add
                  i32.load
                  local.tee 1
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 0
                i32.load offset=8
                local.tee 1
                local.get 2
                i32.store offset=12
                local.get 2
                local.get 1
                i32.store offset=8
                br 1 (;@5;)
              end
              local.get 0
              i32.const 20
              i32.add
              local.get 0
              i32.const 16
              i32.add
              local.get 2
              select
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.set 5
                local.get 1
                local.tee 2
                i32.const 20
                i32.add
                local.get 2
                i32.const 16
                i32.add
                local.get 2
                i32.load offset=20
                local.tee 1
                select
                local.set 4
                local.get 2
                i32.const 20
                i32.const 16
                local.get 1
                select
                i32.add
                i32.load
                local.tee 1
                br_if 0 (;@6;)
              end
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 0
              i32.load offset=28
              i32.const 2
              i32.shl
              i32.const 1050140
              i32.add
              local.tee 1
              i32.load
              local.get 0
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.load offset=16
                local.get 0
                i32.eq
                br_if 1 (;@5;)
                local.get 3
                local.get 2
                i32.store offset=20
                local.get 2
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
              local.get 2
              i32.store
              local.get 2
              i32.eqz
              br_if 4 (;@1;)
              br 2 (;@3;)
            end
            local.get 3
            local.get 2
            i32.store offset=16
            local.get 2
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=8
          local.tee 0
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store offset=12
            local.get 2
            local.get 0
            i32.store offset=8
            return
          end
          i32.const 1050548
          i32.const 1050548
          i32.load
          i32.const -2
          local.get 1
          i32.const 3
          i32.shr_u
          i32.rotl
          i32.and
          i32.store
          return
        end
        local.get 2
        local.get 3
        i32.store offset=24
        local.get 0
        i32.load offset=16
        local.tee 1
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.store offset=16
          local.get 1
          local.get 2
          i32.store offset=24
        end
        local.get 0
        i32.load offset=20
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.store offset=20
        local.get 0
        local.get 2
        i32.store offset=24
        return
      end
      return
    end
    i32.const 1050552
    i32.const 1050552
    i32.load
    i32.const -2
    local.get 0
    i32.load offset=28
    i32.rotl
    i32.and
    i32.store)
  (func (;8;) (type 0) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 1
      i32.const 8
      i32.shr_u
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 31
      local.get 1
      i32.const 16777216
      i32.ge_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 38
      local.get 3
      i32.clz
      local.tee 3
      i32.sub
      i32.shr_u
      i32.const 1
      i32.and
      local.get 3
      i32.const 1
      i32.shl
      i32.or
      i32.const 62
      i32.xor
    end
    local.tee 2
    i32.store offset=28
    local.get 2
    i32.const 2
    i32.shl
    i32.const 1050140
    i32.add
    local.set 4
    i32.const 1
    local.get 2
    i32.shl
    local.tee 3
    i32.const 1050552
    i32.load
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 0
      i32.store
      local.get 0
      local.get 4
      i32.store offset=24
      local.get 0
      local.get 0
      i32.store offset=12
      local.get 0
      local.get 0
      i32.store offset=8
      i32.const 1050552
      i32.const 1050552
      i32.load
      local.get 3
      i32.or
      i32.store
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 4
        i32.load
        local.tee 3
        i32.load offset=4
        i32.const -8
        i32.and
        i32.eq
        if  ;; label = @3
          local.get 3
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.const 25
        local.get 2
        i32.const 1
        i32.shr_u
        i32.sub
        i32.const 0
        local.get 2
        i32.const 31
        i32.ne
        select
        i32.shl
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 5
          i32.const 29
          i32.shr_u
          i32.const 4
          i32.and
          i32.add
          local.tee 4
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.shl
          local.set 5
          local.get 2
          local.set 3
          local.get 2
          i32.load offset=4
          i32.const -8
          i32.and
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.store offset=12
      local.get 2
      local.get 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=8
      return
    end
    local.get 4
    i32.const 16
    i32.add
    local.get 0
    i32.store
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 0
    local.get 0
    i32.store offset=12
    local.get 0
    local.get 0
    i32.store offset=8)
  (func (;9;) (type 6) (param f64) (result f64)
    (local f64 f64 i64 i64 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 3
          i64.const 4503599627370496
          i64.ge_s
          if  ;; label = @4
            local.get 3
            i64.const 9218868437227405311
            i64.gt_u
            br_if 3 (;@1;)
            i32.const -1023
            local.set 6
            local.get 3
            i64.const 32
            i64.shr_u
            local.tee 4
            i64.const 1072693248
            i64.ne
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              br 2 (;@3;)
            end
            i32.const 1072693248
            local.get 3
            i32.wrap_i64
            br_if 1 (;@3;)
            drop
            f64.const 0x0p+0 (;=0;)
            return
          end
          local.get 0
          f64.const 0x0p+0 (;=0;)
          f64.eq
          if  ;; label = @4
            f64.const -0x1p+0 (;=-1;)
            local.get 0
            local.get 0
            f64.mul
            f64.div
            return
          end
          local.get 3
          i64.const 0
          i64.lt_s
          br_if 1 (;@2;)
          i32.const -1077
          local.set 6
          local.get 0
          f64.const 0x1p+54 (;=1.80144e+16;)
          f64.mul
          i64.reinterpret_f64
          local.tee 3
          i64.const 32
          i64.shr_u
          i32.wrap_i64
        end
        i32.const 614242
        i32.add
        local.tee 5
        i32.const 20
        i32.shr_u
        local.get 6
        i32.add
        f64.convert_i32_s
        local.tee 1
        f64.const 0x1.62e42feep-1 (;=0.693147;)
        f64.mul
        local.get 3
        i64.const 4294967295
        i64.and
        local.get 5
        i32.const 1048575
        i32.and
        i32.const 1072079006
        i32.add
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        f64.reinterpret_i64
        f64.const -0x1p+0 (;=-1;)
        f64.add
        local.tee 0
        local.get 1
        f64.const 0x1.a39ef35793c76p-33 (;=1.90821e-10;)
        f64.mul
        local.get 0
        local.get 0
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        local.tee 1
        local.get 0
        local.get 0
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f64.mul
        local.tee 2
        local.get 1
        local.get 1
        f64.mul
        local.tee 1
        local.get 1
        f64.mul
        local.tee 0
        local.get 0
        local.get 0
        f64.const 0x1.39a09d078c69fp-3 (;=0.153138;)
        f64.mul
        f64.const 0x1.c71c51d8e78afp-3 (;=0.222222;)
        f64.add
        f64.mul
        f64.const 0x1.999999997fa04p-2 (;=0.4;)
        f64.add
        f64.mul
        local.get 1
        local.get 0
        local.get 0
        local.get 0
        f64.const 0x1.2f112df3e5244p-3 (;=0.147982;)
        f64.mul
        f64.const 0x1.7466496cb03dep-3 (;=0.181836;)
        f64.add
        f64.mul
        f64.const 0x1.2492494229359p-2 (;=0.285714;)
        f64.add
        f64.mul
        f64.const 0x1.5555555555593p-1 (;=0.666667;)
        f64.add
        f64.mul
        f64.add
        f64.add
        f64.mul
        f64.add
        local.get 2
        f64.sub
        f64.add
        f64.add
        return
      end
      local.get 0
      local.get 0
      f64.sub
      f64.const 0x0p+0 (;=0;)
      f64.div
      local.set 0
    end
    local.get 0)
  (func (;10;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    i32.const 10
    local.set 2
    local.get 0
    i32.load
    local.tee 4
    local.set 0
    local.get 4
    i32.const 1000
    i32.ge_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 6
        i32.const 6
        i32.add
        local.get 2
        i32.add
        local.tee 3
        i32.const 4
        i32.sub
        local.get 0
        local.tee 5
        local.get 0
        i32.const 10000
        i32.div_u
        local.tee 0
        i32.const 10000
        i32.mul
        i32.sub
        local.tee 7
        i32.const 65535
        i32.and
        i32.const 100
        i32.div_u
        local.tee 8
        i32.const 1
        i32.shl
        i32.load16_u offset=1049504 align=1
        i32.store16 align=1
        local.get 3
        i32.const 2
        i32.sub
        local.get 7
        local.get 8
        i32.const 100
        i32.mul
        i32.sub
        i32.const 65535
        i32.and
        i32.const 1
        i32.shl
        i32.load16_u offset=1049504 align=1
        i32.store16 align=1
        local.get 2
        i32.const 4
        i32.sub
        local.set 2
        local.get 5
        i32.const 9999999
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 9
    i32.gt_u
    if  ;; label = @1
      local.get 2
      i32.const 2
      i32.sub
      local.tee 2
      local.get 6
      i32.const 6
      i32.add
      i32.add
      local.get 0
      local.get 0
      i32.const 65535
      i32.and
      i32.const 100
      i32.div_u
      local.tee 0
      i32.const 100
      i32.mul
      i32.sub
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.load16_u offset=1049504 align=1
      i32.store16 align=1
    end
    i32.const 0
    local.get 4
    local.get 0
    select
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.tee 2
      local.get 6
      i32.const 6
      i32.add
      i32.add
      local.get 0
      i32.const 1
      i32.shl
      i32.load8_u offset=1049505
      i32.store8
    end
    block (result i32)  ;; label = @1
      local.get 6
      i32.const 6
      i32.add
      local.get 2
      i32.add
      local.set 7
      i32.const 0
      local.set 4
      i32.const 43
      i32.const 1114112
      local.get 1
      i32.load offset=8
      local.tee 3
      i32.const 2097152
      i32.and
      local.tee 0
      select
      local.set 8
      local.get 3
      i32.const 8388608
      i32.and
      i32.eqz
      i32.eqz
      local.set 10
      block  ;; label = @2
        i32.const 10
        local.get 2
        i32.sub
        local.tee 11
        local.get 0
        i32.const 21
        i32.shr_u
        i32.add
        local.tee 0
        local.get 1
        i32.load16_u offset=12
        local.tee 5
        i32.lt_u
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 16777216
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 0
                i32.sub
                local.set 5
                i32.const 0
                local.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 29
                      i32.shr_u
                      i32.const 3
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 5
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.const 65534
                  i32.and
                  i32.const 1
                  i32.shr_u
                  local.set 0
                end
                local.get 3
                i32.const 2097151
                i32.and
                local.set 9
                local.get 1
                i32.load offset=4
                local.set 3
                local.get 1
                i32.load
                local.set 1
                loop  ;; label = @7
                  local.get 4
                  i32.const 65535
                  i32.and
                  local.get 0
                  i32.const 65535
                  i32.and
                  i32.ge_u
                  br_if 2 (;@5;)
                  i32.const 1
                  local.set 2
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 1
                  local.get 9
                  local.get 3
                  i32.load offset=16
                  call_indirect (type 1)
                  i32.eqz
                  br_if 0 (;@7;)
                end
                br 4 (;@2;)
              end
              local.get 1
              local.get 1
              i64.load offset=8 align=4
              local.tee 12
              i32.wrap_i64
              i32.const -1612709888
              i32.and
              i32.const 536870960
              i32.or
              i32.store offset=8
              i32.const 1
              local.set 2
              local.get 1
              i32.load
              local.tee 3
              local.get 1
              i32.load offset=4
              local.tee 9
              local.get 8
              local.get 10
              call 21
              br_if 3 (;@2;)
              local.get 5
              local.get 0
              i32.sub
              i32.const 65535
              i32.and
              local.set 0
              loop  ;; label = @6
                local.get 4
                i32.const 65535
                i32.and
                local.get 0
                i32.ge_u
                br_if 2 (;@4;)
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 3
                i32.const 48
                local.get 9
                i32.load offset=16
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            i32.const 1
            local.set 2
            local.get 1
            local.get 3
            local.get 8
            local.get 10
            call 21
            br_if 2 (;@2;)
            local.get 1
            local.get 7
            local.get 11
            local.get 3
            i32.load offset=12
            call_indirect (type 2)
            br_if 2 (;@2;)
            i32.const 0
            local.set 4
            local.get 5
            local.get 0
            i32.sub
            i32.const 65535
            i32.and
            local.set 0
            loop  ;; label = @5
              local.get 4
              i32.const 65535
              i32.and
              local.tee 5
              local.get 0
              i32.lt_u
              local.set 2
              local.get 0
              local.get 5
              i32.le_u
              br_if 3 (;@2;)
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 1
              local.get 9
              local.get 3
              i32.load offset=16
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 3
          local.get 7
          local.get 11
          local.get 9
          i32.load offset=12
          call_indirect (type 2)
          br_if 1 (;@2;)
          local.get 1
          local.get 12
          i64.store offset=8 align=4
          i32.const 0
          br 2 (;@1;)
        end
        i32.const 1
        local.set 2
        local.get 1
        i32.load
        local.tee 0
        local.get 1
        i32.load offset=4
        local.tee 1
        local.get 8
        local.get 10
        call 21
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        local.get 11
        local.get 1
        i32.load offset=12
        call_indirect (type 2)
        local.set 2
      end
      local.get 2
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  (func (;11;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 4
    local.set 2
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 1
      i32.const 128
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 2
      local.get 1
      i32.const 2048
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 3
      i32.const 4
      local.get 1
      i32.const 65536
      i32.lt_u
      select
    end
    local.tee 6
    local.get 0
    i32.load
    local.get 4
    i32.sub
    i32.gt_u
    if (result i32)  ;; label = @1
      local.get 0
      local.get 4
      local.get 6
      call 14
      local.get 0
      i32.load offset=8
    else
      local.get 2
    end
    local.get 0
    i32.load offset=4
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.const 128
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 63
        i32.and
        i32.const -128
        i32.or
        local.set 5
        local.get 1
        i32.const 6
        i32.shr_u
        local.set 3
        local.get 1
        i32.const 2048
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.get 5
          i32.store8 offset=1
          local.get 2
          local.get 3
          i32.const 192
          i32.or
          i32.store8
          br 2 (;@1;)
        end
        local.get 1
        i32.const 12
        i32.shr_u
        local.set 7
        local.get 3
        i32.const 63
        i32.and
        i32.const -128
        i32.or
        local.set 3
        local.get 1
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 2
          local.get 5
          i32.store8 offset=2
          local.get 2
          local.get 3
          i32.store8 offset=1
          local.get 2
          local.get 7
          i32.const 224
          i32.or
          i32.store8
          br 2 (;@1;)
        end
        local.get 2
        local.get 5
        i32.store8 offset=3
        local.get 2
        local.get 3
        i32.store8 offset=2
        local.get 2
        local.get 7
        i32.const 63
        i32.and
        i32.const -128
        i32.or
        i32.store8 offset=1
        local.get 2
        local.get 1
        i32.const 18
        i32.shr_u
        i32.const -16
        i32.or
        i32.store8
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.store8
    end
    local.get 0
    local.get 4
    local.get 6
    i32.add
    i32.store offset=8
    i32.const 0)
  (func (;12;) (type 10) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1050136
    i32.const 1050136
    i32.load
    local.tee 6
    i32.const 1
    i32.add
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    drop
                    i32.const 1
                    i32.const 1050116
                    i32.load8_u
                    br_if 0 (;@8;)
                    drop
                    i32.const 1050116
                    i32.const 1
                    i32.store8
                    i32.const 1050112
                    i32.const 1050112
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    i32.const 2
                  end
                  i32.const 255
                  i32.and
                  br_table 3 (;@4;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 1050124
                i32.load
                local.tee 6
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 6
                local.get 6
                i32.const 1
                i32.add
                local.tee 7
                i32.gt_s
                br_if 3 (;@3;)
                i32.const 1050124
                local.get 7
                i32.store
                i32.const 1050128
                i32.load
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                i32.const 8
                i32.add
                local.get 0
                local.get 1
                i32.load offset=20
                call_indirect (type 0)
                local.get 5
                local.get 4
                i32.store8 offset=29
                local.get 5
                local.get 3
                i32.store8 offset=28
                local.get 5
                local.get 2
                i32.store offset=24
                local.get 5
                local.get 5
                i64.load offset=8
                i64.store offset=16 align=4
                i32.const 1050128
                i32.load
                local.get 5
                i32.const 16
                i32.add
                i32.const 1050132
                i32.load
                i32.load offset=20
                call_indirect (type 0)
                br 1 (;@5;)
              end
              local.get 5
              local.get 0
              local.get 1
              i32.load offset=24
              call_indirect (type 0)
              unreachable
            end
            i32.const 1050124
            i32.const 1050124
            i32.load
            local.tee 0
            i32.const 1
            i32.sub
            i32.store
            local.get 0
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            i32.const 1050116
            i32.const 0
            i32.store8
            local.get 3
            br_if 3 (;@1;)
          end
          unreachable
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 28
        i32.store offset=4
        local.get 0
        i32.const 1049336
        i32.store
        local.get 0
        local.get 0
        i64.extend_i32_u
        i64.const 85899345920
        i64.or
        i64.store offset=8
        i32.const 1048629
        local.get 0
        i32.const 8
        i32.add
        i32.const 1049364
        call 19
        unreachable
      end
      i32.const 1049412
      i32.const 77
      i32.const 1049452
      call 19
      unreachable
    end
    unreachable)
  (func (;13;) (type 0) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    i32.const -2147483648
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=12
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=44
      local.get 2
      i64.const 4294967296
      i64.store offset=36 align=4
      local.get 2
      i32.const 36
      i32.add
      i32.const 1049096
      local.get 3
      i32.load
      local.tee 3
      i32.load
      local.get 3
      i32.load offset=4
      call 5
      drop
      local.get 2
      local.get 2
      i32.load offset=44
      local.tee 3
      i32.store offset=32
      local.get 2
      local.get 2
      i64.load offset=36 align=4
      local.tee 4
      i64.store offset=24
      local.get 1
      local.get 3
      i32.store offset=8
      local.get 1
      local.get 4
      i64.store align=4
    end
    local.get 1
    i32.load offset=8
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.load align=4
    local.set 4
    local.get 1
    i64.const 4294967296
    i64.store align=4
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    local.get 4
    i64.store offset=8
    i32.const 12
    i32.const 4
    call 36
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 4
      i32.const 12
      call 38
      unreachable
    end
    local.get 1
    local.get 2
    i32.load offset=16
    i32.store offset=8
    local.get 1
    local.get 2
    i64.load offset=8
    i64.store align=4
    local.get 0
    i32.const 1049396
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  (func (;14;) (type 3) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 2
    local.get 1
    local.get 2
    i32.add
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      i32.const 0
      i32.const 0
      call 25
      unreachable
    end
    local.get 9
    i32.const 4
    i32.add
    local.set 11
    local.get 0
    i32.load offset=4
    local.set 10
    i32.const 1
    local.set 12
    i32.const 4
    local.set 1
    block  ;; label = @1
      i32.const 8
      local.get 5
      local.get 0
      i32.load
      local.tee 2
      i32.const 1
      i32.shl
      local.tee 6
      local.get 5
      local.get 6
      i32.gt_u
      select
      local.tee 5
      local.get 5
      i32.const 8
      i32.le_u
      select
      local.tee 13
      i64.extend_i32_u
      local.tee 14
      i64.const 32
      i64.shr_u
      i64.eqz
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      local.get 14
      i32.wrap_i64
      local.tee 5
      i32.const 2147483647
      i32.gt_u
      if  ;; label = @2
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            if  ;; label = @5
              block (result i32)  ;; label = @6
                i32.const 0
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          i32.const 4
                          i32.sub
                          local.tee 7
                          i32.load
                          local.tee 8
                          i32.const -8
                          i32.and
                          local.tee 3
                          i32.const 4
                          i32.const 8
                          local.get 8
                          i32.const 3
                          i32.and
                          local.tee 4
                          select
                          local.get 2
                          i32.add
                          i32.ge_u
                          if  ;; label = @12
                            local.get 4
                            i32.const 0
                            local.get 2
                            i32.const 39
                            i32.add
                            local.get 3
                            i32.lt_u
                            select
                            br_if 1 (;@11;)
                            local.get 5
                            i32.const -65588
                            i32.gt_u
                            br_if 5 (;@7;)
                            i32.const 16
                            local.get 5
                            i32.const 11
                            i32.add
                            i32.const -8
                            i32.and
                            local.get 5
                            i32.const 11
                            i32.lt_u
                            select
                            local.set 2
                            local.get 10
                            i32.const 8
                            i32.sub
                            local.set 6
                            local.get 4
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              i32.eqz
                              local.get 2
                              i32.const 256
                              i32.lt_u
                              i32.or
                              local.get 3
                              local.get 2
                              i32.sub
                              i32.const 131072
                              i32.gt_u
                              local.get 2
                              local.get 3
                              i32.ge_u
                              i32.or
                              i32.or
                              br_if 5 (;@8;)
                              local.get 10
                              br 7 (;@6;)
                            end
                            local.get 3
                            local.get 6
                            i32.add
                            local.set 4
                            block  ;; label = @13
                              local.get 2
                              local.get 3
                              i32.gt_u
                              if  ;; label = @14
                                local.get 4
                                i32.const 1050568
                                i32.load
                                i32.eq
                                br_if 1 (;@13;)
                                i32.const 1050564
                                i32.load
                                local.get 4
                                i32.ne
                                if  ;; label = @15
                                  local.get 4
                                  i32.load offset=4
                                  local.tee 8
                                  i32.const 2
                                  i32.and
                                  br_if 7 (;@8;)
                                  local.get 8
                                  i32.const -8
                                  i32.and
                                  local.tee 8
                                  local.get 3
                                  i32.add
                                  local.tee 3
                                  local.get 2
                                  i32.lt_u
                                  br_if 7 (;@8;)
                                  local.get 4
                                  local.get 8
                                  call 7
                                  local.get 3
                                  local.get 2
                                  i32.sub
                                  local.tee 4
                                  i32.const 16
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 2
                                    local.get 7
                                    i32.load
                                    i32.const 1
                                    i32.and
                                    i32.or
                                    i32.const 2
                                    i32.or
                                    i32.store
                                    local.get 2
                                    local.get 6
                                    i32.add
                                    local.tee 2
                                    local.get 4
                                    i32.const 3
                                    i32.or
                                    i32.store offset=4
                                    local.get 3
                                    local.get 6
                                    i32.add
                                    local.tee 3
                                    local.get 3
                                    i32.load offset=4
                                    i32.const 1
                                    i32.or
                                    i32.store offset=4
                                    local.get 2
                                    local.get 4
                                    call 6
                                    br 7 (;@9;)
                                  end
                                  local.get 7
                                  local.get 3
                                  local.get 7
                                  i32.load
                                  i32.const 1
                                  i32.and
                                  i32.or
                                  i32.const 2
                                  i32.or
                                  i32.store
                                  local.get 3
                                  local.get 6
                                  i32.add
                                  local.tee 2
                                  local.get 2
                                  i32.load offset=4
                                  i32.const 1
                                  i32.or
                                  i32.store offset=4
                                  br 6 (;@9;)
                                end
                                i32.const 1050556
                                i32.load
                                local.get 3
                                i32.add
                                local.tee 3
                                local.get 2
                                i32.lt_u
                                br_if 6 (;@8;)
                                block  ;; label = @15
                                  local.get 3
                                  local.get 2
                                  i32.sub
                                  local.tee 4
                                  i32.const 15
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 8
                                    i32.const 1
                                    i32.and
                                    local.get 3
                                    i32.or
                                    i32.const 2
                                    i32.or
                                    i32.store
                                    local.get 3
                                    local.get 6
                                    i32.add
                                    local.tee 2
                                    local.get 2
                                    i32.load offset=4
                                    i32.const 1
                                    i32.or
                                    i32.store offset=4
                                    i32.const 0
                                    local.set 4
                                    i32.const 0
                                    local.set 2
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 2
                                  local.get 8
                                  i32.const 1
                                  i32.and
                                  i32.or
                                  i32.const 2
                                  i32.or
                                  i32.store
                                  local.get 2
                                  local.get 6
                                  i32.add
                                  local.tee 2
                                  local.get 4
                                  i32.const 1
                                  i32.or
                                  i32.store offset=4
                                  local.get 3
                                  local.get 6
                                  i32.add
                                  local.tee 3
                                  local.get 4
                                  i32.store
                                  local.get 3
                                  local.get 3
                                  i32.load offset=4
                                  i32.const -2
                                  i32.and
                                  i32.store offset=4
                                end
                                i32.const 1050564
                                local.get 2
                                i32.store
                                i32.const 1050556
                                local.get 4
                                i32.store
                                br 5 (;@9;)
                              end
                              local.get 3
                              local.get 2
                              i32.sub
                              local.tee 3
                              i32.const 15
                              i32.le_u
                              br_if 4 (;@9;)
                              local.get 7
                              local.get 2
                              local.get 8
                              i32.const 1
                              i32.and
                              i32.or
                              i32.const 2
                              i32.or
                              i32.store
                              local.get 2
                              local.get 6
                              i32.add
                              local.tee 2
                              local.get 3
                              i32.const 3
                              i32.or
                              i32.store offset=4
                              local.get 4
                              local.get 4
                              i32.load offset=4
                              i32.const 1
                              i32.or
                              i32.store offset=4
                              local.get 2
                              local.get 3
                              call 6
                              br 4 (;@9;)
                            end
                            i32.const 1050560
                            i32.load
                            local.get 3
                            i32.add
                            local.tee 3
                            local.get 2
                            i32.gt_u
                            br_if 2 (;@10;)
                            br 4 (;@8;)
                          end
                          i32.const 1049208
                          i32.const 1049256
                          call 26
                          unreachable
                        end
                        i32.const 1049272
                        i32.const 1049320
                        call 26
                        unreachable
                      end
                      local.get 7
                      local.get 2
                      local.get 8
                      i32.const 1
                      i32.and
                      i32.or
                      i32.const 2
                      i32.or
                      i32.store
                      local.get 2
                      local.get 6
                      i32.add
                      local.tee 4
                      local.get 3
                      local.get 2
                      i32.sub
                      local.tee 2
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      i32.const 1050560
                      local.get 2
                      i32.store
                      i32.const 1050568
                      local.get 4
                      i32.store
                    end
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    br 2 (;@6;)
                  end
                  local.get 5
                  call 1
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const -4
                  i32.const -8
                  local.get 7
                  i32.load
                  local.tee 1
                  i32.const 3
                  i32.and
                  select
                  local.get 1
                  i32.const -8
                  i32.and
                  i32.add
                  local.tee 1
                  local.get 1
                  local.get 5
                  i32.gt_u
                  select
                  local.tee 1
                  if  ;; label = @8
                    local.get 2
                    local.get 10
                    local.get 1
                    memory.copy
                  end
                  local.get 2
                  local.set 1
                  local.get 10
                  call 2
                end
                local.get 1
              end
              br 1 (;@4;)
            end
            local.get 5
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 1
              br 2 (;@3;)
            end
            local.get 5
            i32.const 1
            call 36
          end
          local.tee 1
          br_if 0 (;@3;)
          local.get 11
          i32.const 1
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 11
        local.get 1
        i32.store offset=4
        i32.const 0
        local.set 12
      end
      i32.const 8
      local.set 1
    end
    local.get 1
    local.get 11
    i32.add
    local.get 5
    i32.store
    local.get 11
    local.get 12
    i32.store
    local.get 9
    i32.load offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 9
      i32.load offset=8
      local.get 9
      i32.load offset=12
      call 25
      unreachable
    end
    local.get 9
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 13
    i32.store
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  (func (;15;) (type 0) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    i32.const -2147483648
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=12
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=28
      local.get 2
      i64.const 4294967296
      i64.store offset=20 align=4
      local.get 2
      i32.const 20
      i32.add
      i32.const 1049096
      local.get 3
      i32.load
      local.tee 3
      i32.load
      local.get 3
      i32.load offset=4
      call 5
      drop
      local.get 2
      local.get 2
      i32.load offset=28
      local.tee 3
      i32.store offset=16
      local.get 2
      local.get 2
      i64.load offset=20 align=4
      local.tee 4
      i64.store offset=8
      local.get 1
      local.get 3
      i32.store offset=8
      local.get 1
      local.get 4
      i64.store align=4
    end
    local.get 0
    i32.const 1049396
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  (func (;16;) (type 2) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.sub
        local.get 2
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 2
          call 14
          local.get 0
          i32.load offset=8
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 3
      i32.add
      local.get 1
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 2
    local.get 3
    i32.add
    i32.store offset=8
    i32.const 0)
  (func (;17;) (type 3) (param i32 i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    local.get 0
    i32.store offset=8
    local.get 3
    i64.const 77309411328
    local.tee 4
    local.get 3
    i32.const 8
    i32.add
    i64.extend_i32_u
    i64.or
    i64.store offset=24
    local.get 3
    local.get 4
    local.get 3
    i32.const 12
    i32.add
    i64.extend_i32_u
    i64.or
    i64.store offset=16
    i32.const 1048576
    local.get 3
    i32.const 16
    i32.add
    local.get 2
    call 19
    unreachable)
  (func (;18;) (type 0) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    i32.load
    local.set 3
    i32.const 8
    i32.const 4
    call 36
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 4
      i32.const 8
      call 38
      unreachable
    end
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store
    local.get 0
    i32.const 1049380
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  (func (;19;) (type 3) (param i32 i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=16
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    i32.const 1
    i32.store16 offset=28
    local.get 3
    local.get 2
    i32.store offset=24
    local.get 3
    local.get 3
    i32.const 12
    i32.add
    i32.store offset=20
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 3
    i32.const 20
    i32.add
    local.tee 0
    i64.load align=4
    local.set 4
    local.get 1
    local.get 0
    i32.store offset=12
    local.get 1
    local.get 4
    i64.store offset=4 align=4
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.tee 1
    i32.load
    local.tee 2
    i32.load offset=4
    local.tee 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load
      local.set 2
      local.get 0
      local.get 3
      i32.const 1
      i32.shr_u
      i32.store offset=4
      local.get 0
      local.get 2
      i32.store
      local.get 0
      i32.const 1049120
      local.get 1
      i32.load offset=4
      local.get 1
      i32.load offset=8
      local.tee 0
      i32.load8_u offset=8
      local.get 0
      i32.load8_u offset=9
      call 12
      unreachable
    end
    local.get 0
    i32.const -2147483648
    i32.store
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    i32.const 1049148
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=8
    local.tee 0
    i32.load8_u offset=8
    local.get 0
    i32.load8_u offset=9
    call 12
    unreachable)
  (func (;20;) (type 1) (param i32 i32) (result i32)
    local.get 0
    i32.load
    i32.const -2147483648
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=8
      call 30
      return
    end
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 0
    i32.load offset=12
    i32.load
    local.tee 0
    i32.load
    local.get 0
    i32.load offset=4
    call 5)
  (func (;21;) (type 7) (param i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 2
      i32.const 1114112
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      local.get 1
      i32.load offset=16
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      return
    end
    local.get 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 3
    i32.const 0
    local.get 1
    i32.load offset=12
    call_indirect (type 2))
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
  (func (;23;) (type 4) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 1
      call 34
    end)
  (func (;24;) (type 4) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 1
      call 34
    end)
  (func (;25;) (type 0) (param i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call 38
      unreachable
    end
    i32.const 1049468
    i32.const 35
    i32.const 1049488
    call 19
    unreachable)
  (func (;26;) (type 0) (param i32 i32)
    local.get 0
    i32.const 93
    local.get 1
    call 19
    unreachable)
  (func (;27;) (type 3) (param i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call 34
    end)
  (func (;28;) (type 0) (param i32 i32)
    local.get 0
    i32.const 1049200
    i64.load align=4
    i64.store offset=8 align=4
    local.get 0
    i32.const 1049192
    i64.load align=4
    i64.store align=4)
  (func (;29;) (type 0) (param i32 i32)
    local.get 0
    i32.const 1049184
    i64.load align=4
    i64.store offset=8 align=4
    local.get 0
    i32.const 1049176
    i64.load align=4
    i64.store align=4)
  (func (;30;) (type 2) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    i32.load offset=12
    call_indirect (type 2))
  (func (;31;) (type 0) (param i32 i32)
    local.get 0
    i32.const 1049380
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  (func (;32;) (type 1) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    call 30)
  (func (;33;) (type 1) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    call 3)
  (func (;34;) (type 3) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 4
        i32.sub
        i32.load
        local.tee 2
        i32.const -8
        i32.and
        local.tee 3
        i32.const 4
        i32.const 8
        local.get 2
        i32.const 3
        i32.and
        local.tee 2
        select
        local.get 1
        i32.add
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 0
          local.get 3
          local.get 1
          i32.const 39
          i32.add
          i32.gt_u
          select
          br_if 1 (;@2;)
          local.get 0
          call 2
          br 2 (;@1;)
        end
        i32.const 1049208
        i32.const 1049256
        call 26
        unreachable
      end
      i32.const 1049272
      i32.const 1049320
      call 26
      unreachable
    end)
  (func (;35;) (type 2) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 1049096
    local.get 1
    local.get 2
    call 5)
  (func (;36;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 9
      i32.ge_u
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const -65587
          i32.const 16
          local.get 1
          local.get 1
          i32.const 16
          i32.le_u
          select
          local.tee 2
          i32.sub
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          i32.const 16
          local.get 0
          i32.const 11
          i32.add
          i32.const -8
          i32.and
          local.get 0
          i32.const 11
          i32.lt_u
          select
          local.tee 4
          i32.add
          i32.const 12
          i32.add
          call 1
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 8
          i32.sub
          local.set 1
          block  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            local.tee 3
            local.get 0
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i32.const 4
            i32.sub
            local.tee 5
            i32.load
            local.tee 6
            i32.const -8
            i32.and
            local.get 0
            local.get 3
            i32.add
            i32.const 0
            local.get 2
            i32.sub
            i32.and
            i32.const 8
            i32.sub
            local.tee 0
            local.get 2
            i32.const 0
            local.get 0
            local.get 1
            i32.sub
            i32.const 16
            i32.le_u
            select
            i32.add
            local.tee 0
            local.get 1
            i32.sub
            local.tee 2
            i32.sub
            local.set 3
            local.get 6
            i32.const 3
            i32.and
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 0
              i32.load offset=4
              i32.const 1
              i32.and
              i32.or
              i32.const 2
              i32.or
              i32.store offset=4
              local.get 0
              local.get 3
              i32.add
              local.tee 3
              local.get 3
              i32.load offset=4
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 5
              local.get 2
              local.get 5
              i32.load
              i32.const 1
              i32.and
              i32.or
              i32.const 2
              i32.or
              i32.store
              local.get 1
              local.get 2
              i32.add
              local.tee 3
              local.get 3
              i32.load offset=4
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 1
              local.get 2
              call 6
              br 1 (;@4;)
            end
            local.get 1
            i32.load
            local.set 1
            local.get 0
            local.get 3
            i32.store offset=4
            local.get 0
            local.get 1
            local.get 2
            i32.add
            i32.store
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 1
            i32.const 3
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -8
            i32.and
            local.tee 2
            local.get 4
            i32.const 16
            i32.add
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            local.get 1
            i32.const 1
            i32.and
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 0
            local.get 4
            i32.add
            local.tee 1
            local.get 2
            local.get 4
            i32.sub
            local.tee 4
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 0
            local.get 2
            i32.add
            local.tee 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 1
            local.get 4
            call 6
          end
          local.get 0
          i32.const 8
          i32.add
          local.set 3
        end
        local.get 3
        br 1 (;@1;)
      end
      local.get 0
      call 1
    end)
  (func (;37;) (type 0) (param i32 i32)
    local.get 0
    local.get 1
    i64.load align=4
    i64.store)
  (func (;38;) (type 0) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.tee 0
    i32.load
    local.get 0
    i32.load offset=4
    i32.const 1050120
    i32.load
    local.tee 0
    i32.const 2
    local.get 0
    select
    call_indirect (type 0)
    unreachable)
  (func (;39;) (type 1) (param i32 i32) (result i32)
    local.get 1
    i32.const 1049704
    i32.const 24
    call 3)
  (func (;40;) (type 0) (param i32 i32)
    i32.const 1050592
    i32.const 1
    i32.store8)
  (func (;41;) (type 0) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store)
  (func (;42;) (type 5))
  (table (;0;) 21 21 funcref)
  (table (;1;) 1024 externref)
  (memory (;0;) 17)
  (global (;0;) (mut i32) (i32.const 1048576))
  (global (;1;) i32 (i32.const 1050072))
  (global (;2;) i32 (i32.const 1050108))
  (export "memory" (memory 0))
  (export "render_mandelbrot" (func 22))
  (export "__abort_handler" (global 1))
  (export "__instance_terminated" (global 2))
  (export "__wbindgen_externrefs" (table 1))
  (export "__wbindgen_free" (func 27))
  (export "__wbindgen_start" (func 0))
  (elem (;0;) (i32.const 1) func 42 40 24 16 11 35 32 18 31 37 23 20 13 15 41 29 28 10 39 33)
  (data (;0;) (i32.const 1048576) " index out of bounds: the len is \c0\12 but the index is \c0\00/rustc/ac68faa20c58cbccd01ee7208bf3b6e93a7d7f96/library/std/src/sys/sync/rwlock/no_threads.rs\00C:\5cUsers\5cjoacm\5c.cargo\5cregistry\5csrc\5cindex.crates.io-1949cf8c6b5b557f\5cwasm-bindgen-0.2.126\5csrc\5cexternref.rs\00/rustc/ac68faa20c58cbccd01ee7208bf3b6e93a7d7f96/library/alloc/src/raw_vec/mod.rs\00/rust/deps/dlmalloc-0.2.11/src/dlmalloc.rs\00src\5clib.rs\00\00\00{\01\10\00\0a\00\00\00V\00\00\00\10\00\00\00{\01\10\00\0a\00\00\00V\00\00\00\1e\00\00\00{\01\10\00\0a\00\00\00V\00\00\000\00\00\00{\01\10\00\0a\00\00\00V\00\00\00B\00\00\00{\01\10\00\0a\00\00\004\00\00\00\14\00\00\00{\01\10\00\0a\00\00\00/\00\00\00\14\00\00\00\95\00\10\00i\00\00\00\84\00\00\00\11\00\00\00\95\00\10\00i\00\00\00\92\00\00\00\11\00\00\00\03\00\00\00\0c\00\00\00\04\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\00\00\00\00\08\00\00\00\04\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0a\00\00\00\0b\00\00\00\10\00\00\00\04\00\00\00\0c\00\00\00\0d\00\00\00\0e\00\00\00\0f\00\00\00m]\cb\d6,P\ebcxA\a6Wq\1b\8b\b9+\81[\01\bd\86Q\ec\0c\b4\c2\9c\e4\c9\c7\04assertion failed: psize >= size + min_overhead\00\00P\01\10\00*\00\00\00\b1\04\00\00\09\00\00\00assertion failed: psize <= size + max_overhead\00\00P\01\10\00*\00\00\00\b7\04\00\00\0d\00\00\00rwlock overflowed read locks7\00\10\00]\00\00\00\15\00\00\00,\00\00\00\00\00\00\00\08\00\00\00\04\00\00\00\10\00\00\00\03\00\00\00\0c\00\00\00\04\00\00\00\11\00\00\00rwlock has not been locked for reading\00\007\00\10\00]\00\00\00>\00\00\00\09\00\00\00capacity overflow\00\00\00\ff\00\10\00P\00\00\00\1c\00\00\00\05\00\00\0000010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899RefCell already borrowed\03\00\00\00\04\00\00\00\04\00\00\00\06\00\00\00\83\f9\a2\00DNn\00\fc)\15\00\d1W'\00\dd4\f5\00b\db\c0\00<\99\95\00A\90C\00cQ\fe\00\bb\de\ab\00\b7a\c5\00:n$\00\d2MB\00I\06\e0\00\09\ea.\00\1c\92\d1\00\eb\1d\fe\00)\b1\1c\00\e8>\a7\00\f55\82\00D\bb.\00\9c\e9\84\00\b4&p\00A~_\00\d6\919\00S\839\00\9c\f49\00\8b_\84\00(\f9\bd\00\f8\1f;\00\de\ff\97\00\0f\98\05\00\11/\ef\00\0aZ\8b\00m\1fm\00\cf~6\00\09\cb'\00FO\b7\00\9ef?\00-\ea_\00\ba'u\00\e5\eb\c7\00={\f1\00\f79\07\00\92R\8a\00\fbk\ea\00\1f\b1_\00\08]\8d\000\03V\00{\fcF\00\f0\abk\00 \bc\cf\006\f4\9a\00\e3\a9\1d\00^a\91\00\08\1b\e6\00\85\99e\00\a0\14_\00\8d@h\00\80\d8\ff\00'sM\00\06\061\00\caV\15\00\c9\a8s\00{\e2`\00k\8c\c0\00\00\00\00@\fb!\f9?\00\00\00\00-Dt>\00\00\00\80\98F\f8<\00\00\00`Q\ccx;\00\00\00\80\83\1b\f09\00\00\00@ %z8\00\00\00\80\22\82\e36\00\00\00\00\1d\f3i5")
  (data (;1;) (i32.const 1050072) "\01")
  (data (;2;) (i32.const 1050084) "\04"))
