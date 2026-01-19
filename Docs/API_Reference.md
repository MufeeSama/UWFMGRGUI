# API 参考文档

## TUWFMgr 类 (`uUWFMgr.pas`)

`TUWFMgr` 类封装了 `uwfmgr.exe` 的所有命令。

### 方法列表

#### 过滤器 (Filter)
- `FilterEnable`: 启用 UWF 过滤器。
- `FilterDisable`: 禁用 UWF 过滤器。
- `FilterEnableHORM`: 启用 HORM (Hibernate Once/Resume Many)。
- `FilterDisableHORM`: 禁用 HORM。
- `FilterResetSettings`: 重置 UWF 设置为默认值。

#### 覆盖层 (Overlay)
- `OverlaySetSize(SizeMB: Integer)`: 设置覆盖层大小。
- `OverlaySetType(IsDisk: Boolean)`: 设置覆盖层类型 (RAM/Disk)。
- `OverlaySetPassthrough(Enabled: Boolean)`: 启用/禁用透传。
- `OverlayResetPersistentState(Rollback: Boolean)`: 重置持久化状态。
- `OverlaySetWarningThreshold(SizeMB: Integer)`: 设置警告阈值。
- `OverlaySetCriticalThreshold(SizeMB: Integer)`: 设置严重阈值。
- `OverlayCommit`: 提交覆盖层的更改。
- `OverlayGetConfig(out Output: string)`: 获取覆盖层配置。
- `OverlayGetAvailableSpace(out SpaceMB: Integer)`: 获取可用空间。
- `OverlayGetConsumption(out ConsumedMB: Integer)`: 获取当前消耗量。

#### 卷保护 (Volume)
- `VolumeProtect(const VolumeName: string)`: 保护指定卷。
- `VolumeUnprotect(const VolumeName: string)`: 取消保护指定卷。
- `VolumeCreateSwapfile(const VolumeName: string)`: 创建交换文件。
- `VolumeGetConfig(const VolumeName: string; out Output: string)`: 获取卷配置。

#### 文件排除 (File)
- `FileAddExclusion(const Path: string)`: 添加文件排除。
- `FileRemoveExclusion(const Path: string)`: 移除文件排除。
- `FileGetExclusions(const VolumeName: string; out Output: string)`: 获取文件排除列表。
- `FileCommit(const Path: string)`: 提交文件更改。
- `FileCommitDelete(const Path: string)`: 提交文件删除。

#### 注册表排除 (Registry)
- `RegistryAddExclusion(const Key: string)`: 添加注册表排除。
- `RegistryRemoveExclusion(const Key: string)`: 移除注册表排除。
- `RegistryGetExclusions(out Output: string)`: 获取注册表排除列表。
- `RegistryCommit(const Key, Value: string)`: 提交注册表键值更改。
- `RegistryCommitDelete(const Key, Value: string)`: 提交注册表键值删除。

#### 服务模式 (Servicing)
- `ServicingEnable`: 启用服务模式。
- `ServicingDisable`: 禁用服务模式。
- `ServicingUpdateWindows`: 执行 Windows 更新。
- `ServicingGetConfig(out Output: string)`: 获取服务模式配置。

### 事件
- `OnCommandExecuted`: 当命令执行完成后触发，包含命令内容、输出结果和成功状态。
