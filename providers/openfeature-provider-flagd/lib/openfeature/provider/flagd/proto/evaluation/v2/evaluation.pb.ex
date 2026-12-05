defmodule Flagd.Evaluation.V2.AnyFlag do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  oneof(:value, 0)

  field(:reason, 1, type: :string)
  field(:variant, 2, proto3_optional: true, type: :string)
  field(:bool_value, 3, type: :bool, json_name: "boolValue", oneof: 0)
  field(:string_value, 4, type: :string, json_name: "stringValue", oneof: 0)
  field(:double_value, 5, type: :double, json_name: "doubleValue", oneof: 0)
  field(:object_value, 6, type: Google.Protobuf.Struct, json_name: "objectValue", oneof: 0)
  field(:metadata, 7, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveBooleanRequest do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:flag_key, 1, type: :string, json_name: "flagKey")
  field(:context, 2, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveBooleanResponse do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:value, 1, proto3_optional: true, type: :bool)
  field(:reason, 2, type: :string)
  field(:variant, 3, proto3_optional: true, type: :string)
  field(:metadata, 4, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveStringRequest do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:flag_key, 1, type: :string, json_name: "flagKey")
  field(:context, 2, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveStringResponse do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:value, 1, proto3_optional: true, type: :string)
  field(:reason, 2, type: :string)
  field(:variant, 3, proto3_optional: true, type: :string)
  field(:metadata, 4, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveFloatRequest do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:flag_key, 1, type: :string, json_name: "flagKey")
  field(:context, 2, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveFloatResponse do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:value, 1, proto3_optional: true, type: :double)
  field(:reason, 2, type: :string)
  field(:variant, 3, proto3_optional: true, type: :string)
  field(:metadata, 4, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveIntRequest do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:flag_key, 1, type: :string, json_name: "flagKey")
  field(:context, 2, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveIntResponse do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:value, 1, proto3_optional: true, type: :int64)
  field(:reason, 2, type: :string)
  field(:variant, 3, proto3_optional: true, type: :string)
  field(:metadata, 4, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveObjectRequest do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:flag_key, 1, type: :string, json_name: "flagKey")
  field(:context, 2, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.ResolveObjectResponse do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:value, 1, proto3_optional: true, type: Google.Protobuf.Struct)
  field(:reason, 2, type: :string)
  field(:variant, 3, proto3_optional: true, type: :string)
  field(:metadata, 4, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.EventStreamResponse do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3

  field(:type, 1, type: :string)
  field(:data, 2, type: Google.Protobuf.Struct)
end

defmodule Flagd.Evaluation.V2.EventStreamRequest do
  @moduledoc false

  use Protobuf, protoc_gen_elixir_version: "0.15.0", syntax: :proto3
end

defmodule Flagd.Evaluation.V2.Service.Service do
  @moduledoc false

  use GRPC.Service, name: "flagd.evaluation.v2.Service", protoc_gen_elixir_version: "0.15.0"

  rpc(
    :ResolveBoolean,
    Flagd.Evaluation.V2.ResolveBooleanRequest,
    Flagd.Evaluation.V2.ResolveBooleanResponse
  )

  rpc(
    :ResolveString,
    Flagd.Evaluation.V2.ResolveStringRequest,
    Flagd.Evaluation.V2.ResolveStringResponse
  )

  rpc(
    :ResolveFloat,
    Flagd.Evaluation.V2.ResolveFloatRequest,
    Flagd.Evaluation.V2.ResolveFloatResponse
  )

  rpc(:ResolveInt, Flagd.Evaluation.V2.ResolveIntRequest, Flagd.Evaluation.V2.ResolveIntResponse)

  rpc(
    :ResolveObject,
    Flagd.Evaluation.V2.ResolveObjectRequest,
    Flagd.Evaluation.V2.ResolveObjectResponse
  )

  rpc(
    :EventStream,
    Flagd.Evaluation.V2.EventStreamRequest,
    stream(Flagd.Evaluation.V2.EventStreamResponse)
  )
end

defmodule Flagd.Evaluation.V2.Service.Stub do
  @moduledoc false

  use GRPC.Stub, service: Flagd.Evaluation.V2.Service.Service
end
