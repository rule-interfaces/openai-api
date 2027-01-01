public import Async_Sequence
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import OpenAI_Contracts_3
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Images {
    public struct Edits: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Images {
    public var edits: OpenAI.Path.Images.Edits { .init(contract: contract) }
}

extension OpenAI.Path.Images.Edits {
    public func create(
        prompt: String,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Edits.Request.Create.Complexity? = nil,
        model: OpenAIContracts3.Images.Edits.Request.Create.Model? = nil,
        images: [OpenAI.ImageRefParam]? = nil,
        previousRequestId: String? = nil,
        store: Bool? = nil,
        encryptedEditState: String? = nil,
        mask: OpenAI.ImageRefParam? = nil,
        markup: OpenAI.ImageRefParam? = nil,
        n: Int64? = nil,
        quality: OpenAIContracts3.Images.Edits.Request.Create.Quality? = nil,
        inputFidelity: OpenAIContracts3.Images.Edits.Request.Create.InputFidelity? = nil,
        size: OpenAIContracts3.Images.Edits.Request.Create.Size? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil,
        outputFormat: OpenAIContracts3.Images.Edits.Request.Create.OutputFormat? = nil,
        svg: OpenAI.SvgParam? = nil,
        outputCompression: Int64? = nil,
        moderation: OpenAIContracts3.Images.Edits.Request.Create.Moderation? = nil,
        background: OpenAIContracts3.Images.Edits.Request.Create.Background? = nil,
        partialImages: Int64? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
        try await self.contract.images.edits.create(
            OpenAIContracts3.Images.Edits.Request.Create(
                prompt: prompt,
                frameCount: frameCount,
                frameDurationMs: frameDurationMs,
                complexity: complexity,
                model: model,
                images: images,
                previousRequestId: previousRequestId,
                store: store,
                encryptedEditState: encryptedEditState,
                mask: mask,
                markup: markup,
                n: n,
                quality: quality,
                inputFidelity: inputFidelity,
                size: size,
                safetyIdentifier: safetyIdentifier,
                user: user,
                outputFormat: outputFormat,
                svg: svg,
                outputCompression: outputCompression,
                moderation: moderation,
                background: background,
                partialImages: partialImages
            )
        )
    }

    public func createStream(
        prompt: String,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Edits.Request.Create.Complexity? = nil,
        model: OpenAIContracts3.Images.Edits.Request.Create.Model? = nil,
        images: [OpenAI.ImageRefParam]? = nil,
        previousRequestId: String? = nil,
        store: Bool? = nil,
        encryptedEditState: String? = nil,
        mask: OpenAI.ImageRefParam? = nil,
        markup: OpenAI.ImageRefParam? = nil,
        n: Int64? = nil,
        quality: OpenAIContracts3.Images.Edits.Request.Create.Quality? = nil,
        inputFidelity: OpenAIContracts3.Images.Edits.Request.Create.InputFidelity? = nil,
        size: OpenAIContracts3.Images.Edits.Request.Create.Size? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil,
        outputFormat: OpenAIContracts3.Images.Edits.Request.Create.OutputFormat? = nil,
        svg: OpenAI.SvgParam? = nil,
        outputCompression: Int64? = nil,
        moderation: OpenAIContracts3.Images.Edits.Request.Create.Moderation? = nil,
        background: OpenAIContracts3.Images.Edits.Request.Create.Background? = nil,
        partialImages: Int64? = nil
    ) async throws(OpenAI.Failure) -> Async.Sequence.Witness<OpenAI.ImageEditStreamEvent, OpenAI.Failure> {
        try await self.contract.images.edits.createStream(
            OpenAIContracts3.Images.Edits.Request.Create(
                prompt: prompt,
                frameCount: frameCount,
                frameDurationMs: frameDurationMs,
                complexity: complexity,
                model: model,
                images: images,
                previousRequestId: previousRequestId,
                store: store,
                encryptedEditState: encryptedEditState,
                mask: mask,
                markup: markup,
                n: n,
                quality: quality,
                inputFidelity: inputFidelity,
                size: size,
                safetyIdentifier: safetyIdentifier,
                user: user,
                outputFormat: outputFormat,
                svg: svg,
                outputCompression: outputCompression,
                moderation: moderation,
                background: background,
                partialImages: partialImages
            )
        )
    }

    public func createMultipart(
        image: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Image,
        prompt: String,
        model: String,
        mask: HTTP.Body.Multipart.File? = nil,
        markup: HTTP.Body.Multipart.File? = nil,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Complexity? = nil,
        encryptedEditState: String? = nil,
        moderation: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Moderation? = nil,
        background: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Background? = nil,
        n: Int64? = nil,
        size: String? = nil,
        responseFormat: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.ResponseFormat? = nil,
        outputFormat: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.OutputFormat? = nil,
        svg: OpenAI.SvgParamForm? = nil,
        outputCompression: Int64? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil,
        inputFidelity: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.InputFidelity? = nil,
        partialImages: Int64? = nil,
        quality: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Quality? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
        try await self.contract.images.edits.createMultipart(
            OpenAIContracts3.Images.Edits.Request.CreateMultipart(
                image: image,
                prompt: prompt,
                model: model,
                mask: mask,
                markup: markup,
                frameCount: frameCount,
                frameDurationMs: frameDurationMs,
                complexity: complexity,
                encryptedEditState: encryptedEditState,
                moderation: moderation,
                background: background,
                n: n,
                size: size,
                responseFormat: responseFormat,
                outputFormat: outputFormat,
                svg: svg,
                outputCompression: outputCompression,
                safetyIdentifier: safetyIdentifier,
                user: user,
                inputFidelity: inputFidelity,
                partialImages: partialImages,
                quality: quality
            )
        )
    }

    public func createMultipartStream(
        image: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Image,
        prompt: String,
        model: String,
        mask: HTTP.Body.Multipart.File? = nil,
        markup: HTTP.Body.Multipart.File? = nil,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Complexity? = nil,
        encryptedEditState: String? = nil,
        moderation: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Moderation? = nil,
        background: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Background? = nil,
        n: Int64? = nil,
        size: String? = nil,
        responseFormat: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.ResponseFormat? = nil,
        outputFormat: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.OutputFormat? = nil,
        svg: OpenAI.SvgParamForm? = nil,
        outputCompression: Int64? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil,
        inputFidelity: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.InputFidelity? = nil,
        partialImages: Int64? = nil,
        quality: OpenAIContracts3.Images.Edits.Request.CreateMultipart.Values.Quality? = nil
    ) async throws(OpenAI.Failure) -> Async.Sequence.Witness<OpenAI.ImageEditStreamEvent, OpenAI.Failure> {
        try await self.contract.images.edits.createMultipartStream(
            OpenAIContracts3.Images.Edits.Request.CreateMultipart(
                image: image,
                prompt: prompt,
                model: model,
                mask: mask,
                markup: markup,
                frameCount: frameCount,
                frameDurationMs: frameDurationMs,
                complexity: complexity,
                encryptedEditState: encryptedEditState,
                moderation: moderation,
                background: background,
                n: n,
                size: size,
                responseFormat: responseFormat,
                outputFormat: outputFormat,
                svg: svg,
                outputCompression: outputCompression,
                safetyIdentifier: safetyIdentifier,
                user: user,
                inputFidelity: inputFidelity,
                partialImages: partialImages,
                quality: quality
            )
        )
    }
}
