/// Pinned FluidInference Core ML exports. Paths are relative to the precision folder.
enum CohereModelFiles {
    static let transcribe2Repository = "FluidInference/cohere-transcribe-2.0-coreml"
    static let transcribe2Revision = "3f6bb6d6f043ce1b3f642a1e879f3aea01ece01c"
    static let transcribe2Files: [ModelAssetFile] = [
        .init(path: "alignment_tokenizer.json", sizeBytes: 1639617, sha256: "f8cc0473d6eddf38289a2084c3a12bbf211911ff95819fe5f3ee43c113bb1587"),
        .init(path: "cohere_alignment_head.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "3dca19976f6a69fa514335ab7f7d331e4764de30a667963d1951167eca972fab"),
        .init(path: "cohere_alignment_head.mlmodelc/coremldata.bin", sizeBytes: 738, sha256: "318109c67e3d342972041797efc749e355e759c0638537a92fdd82f5d8572e9d"),
        .init(path: "cohere_alignment_head.mlmodelc/metadata.json", sizeBytes: 3489, sha256: "2329a33037e1c8becdfae15239b66eccc614d0e842d8d6cb77e2f7cab386acbe"),
        .init(path: "cohere_alignment_head.mlmodelc/model.mil", sizeBytes: 55317, sha256: "8e8d58c43a7e0bbab28ab546fe5cf4f53386091d395e6c496b44c0595844f839"),
        .init(path: "cohere_alignment_head.mlmodelc/weights/weight.bin", sizeBytes: 84969024, sha256: "c2b334e9ea35e62542153ff8e3408cf215150f1257641a3cc64979ec2b91617f"),
        .init(path: "cohere_cross_kv.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "cb3554cefd2b1cd94daa244af33b02239d6d7a6ee2e7a5a312018bffd40b5744"),
        .init(path: "cohere_cross_kv.mlmodelc/coremldata.bin", sizeBytes: 940, sha256: "f48584ecbc0debd0b21f62d0d497b91cd005d511f340337ccd847f25b8b92237"),
        .init(path: "cohere_cross_kv.mlmodelc/metadata.json", sizeBytes: 6777, sha256: "b914afd381683a0f49c56bd4a48a64b2e8412be4f68418cb054796bf94958b9d"),
        .init(path: "cohere_cross_kv.mlmodelc/model.mil", sizeBytes: 43866, sha256: "c58a1e7a280ca2a3acd7de523ab1224fdacb75388dd1ecdc291df58c8aa7eafe"),
        .init(path: "cohere_cross_kv.mlmodelc/weights/weight.bin", sizeBytes: 33560192, sha256: "6c07f51721a18b68fcea4bf4538dd88989b3cbf23ba9daa9c9b11be614a72dcb"),
        .init(path: "cohere_decoder_cache_external_v5.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "767d051285c50bd3dc2ccf3354cdbcc90a0458d535b2befcf8165f39e521d368"),
        .init(path: "cohere_decoder_cache_external_v5.mlmodelc/coremldata.bin", sizeBytes: 2079, sha256: "da7de13506314bf4c3204a4d5860b8ce6ef537647c9be47d18e152b4f3b9e9cc"),
        .init(path: "cohere_decoder_cache_external_v5.mlmodelc/metadata.json", sizeBytes: 18562, sha256: "3655358ed5c8d1386955851feb7601a04d5296b57f8d3eeede38454d2578fb1f"),
        .init(path: "cohere_decoder_cache_external_v5.mlmodelc/model.mil", sizeBytes: 331542, sha256: "f7b79aee7310a9366a0ec3f23074259047627992fadef6928189bceb82989d5d"),
        .init(path: "cohere_decoder_cache_external_v5.mlmodelc/weights/weight.bin", sizeBytes: 268674112, sha256: "d1fc1eb268a83833030a283c21467b07c19a8659ccd8194bce35ea4e437218a7"),
        .init(path: "cohere_encoder_v3.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "699b1f2afbe09908a18ef8687ef5a1eeb1cee9904fe6cb2a8a703e8e82168c0c"),
        .init(path: "cohere_encoder_v3.mlmodelc/coremldata.bin", sizeBytes: 758, sha256: "cf06615b0fd4142d70ad106540b98c46118774275a802baa4276d3ee1e16df14"),
        .init(path: "cohere_encoder_v3.mlmodelc/metadata.json", sizeBytes: 3548, sha256: "14acc0ede98484a08d9a41ebae8251a156cf6ed187ab6ce73167db42152c5a53"),
        .init(path: "cohere_encoder_v3.mlmodelc/model.mil", sizeBytes: 2272105, sha256: "fa911ab22e2bd70f261a1ed79114acce9f7dea8184dcde4b22316ecec6dcd6c1"),
        .init(path: "cohere_encoder_v3.mlmodelc/weights/weight.bin", sizeBytes: 3949896320, sha256: "60d281eac35b82692881902d0bdb6cb2eeadd0ccd9d56268f69a350f764fac25"),
        .init(path: "vocab.json", sizeBytes: 322131, sha256: "43439bf10b6818ed8df748a119abd0c8bd8d4d783baf5fa470d3a16903311076")
    ]

    static let transcribe2NanoRepository = "FluidInference/cohere-transcribe-2.0-nano-coreml"
    static let transcribe2NanoRevision = "e7abe35295a4d6e7cea3d8c81655f7223f10b31f"
    static let transcribe2NanoFiles: [ModelAssetFile] = [
        .init(path: "alignment_tokenizer.json", sizeBytes: 1639617, sha256: "f8cc0473d6eddf38289a2084c3a12bbf211911ff95819fe5f3ee43c113bb1587"),
        .init(path: "cohere_alignment_head.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "80194757ad5bf93ade57a102ee9c1dd9af4537eb0d7090d47fcd88b0c2100f4f"),
        .init(path: "cohere_alignment_head.mlmodelc/coremldata.bin", sizeBytes: 738, sha256: "3477c0b78200a83872070a506e9dd0ab75118866750d23a3dccd5e35e4960abe"),
        .init(path: "cohere_alignment_head.mlmodelc/metadata.json", sizeBytes: 3485, sha256: "55194e468d8359eb432a81b07a4cabe459aeaac8b75d777457e10eb862c206b3"),
        .init(path: "cohere_alignment_head.mlmodelc/model.mil", sizeBytes: 55308, sha256: "7574ddbac4741b9bcd635998a5f2f1111e0d191db3e5e971de5c6fc900e54561"),
        .init(path: "cohere_alignment_head.mlmodelc/weights/weight.bin", sizeBytes: 53796416, sha256: "f7d7d7f7b0554a406c1955d85b8a018df8e9460b08c18aae1d60f19a93540f2e"),
        .init(path: "cohere_cross_kv.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "d0a57fa09e967b8dc6cf4c7eee3f18573851e5fad59f88ec8d9342c87e544393"),
        .init(path: "cohere_cross_kv.mlmodelc/coremldata.bin", sizeBytes: 708, sha256: "31d91870cebca71a254aaac74d610a9bfb5255a69e35314b0c4acaf1979fdf56"),
        .init(path: "cohere_cross_kv.mlmodelc/metadata.json", sizeBytes: 4245, sha256: "1a6b24a3e0a9061e104950c7cb67f4aba648f8318973b8477b7ed9abc6392bff"),
        .init(path: "cohere_cross_kv.mlmodelc/model.mil", sizeBytes: 22127, sha256: "3da561cffc85ae35d080fd3183a937de2d68f98b15a1b5904d47cc5bb928ed9f"),
        .init(path: "cohere_cross_kv.mlmodelc/weights/weight.bin", sizeBytes: 16781184, sha256: "9bb78b81803bcbf2e4d194dfebf2e84a96359fc56d94404bab3a80b661d328d7"),
        .init(path: "cohere_decoder_cache_external_v5_int8.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "d2db31cba9f1bce69328b494634b0e600c0d3edd6839821d4a143357711fafd3"),
        .init(path: "cohere_decoder_cache_external_v5_int8.mlmodelc/coremldata.bin", sizeBytes: 1351, sha256: "a9135d4ea66cc3b0458b91426fd82e574e973ce25ffeb974c14db90043fe8725"),
        .init(path: "cohere_decoder_cache_external_v5_int8.mlmodelc/metadata.json", sizeBytes: 11006, sha256: "2b476dae224f26b5ce2b997e81d6426283435165667e347132ac453c19870395"),
        .init(path: "cohere_decoder_cache_external_v5_int8.mlmodelc/model.mil", sizeBytes: 186523, sha256: "96d840cbd1117078d602cf2b6015b641f9369322c4acd78f0f2d3f693aed0f86"),
        .init(path: "cohere_decoder_cache_external_v5_int8.mlmodelc/weights/weight.bin", sizeBytes: 75859328, sha256: "1151b9245a6a68e1fd2479805e6032943ba20e9903d53ec54442602010cf728b"),
        .init(path: "cohere_encoder_v3.mlmodelc/analytics/coremldata.bin", sizeBytes: 243, sha256: "c467108ec9242bedfdc18019cd433fd7af1aeaeee579b1ca7282f7cb78cc0287"),
        .init(path: "cohere_encoder_v3.mlmodelc/coremldata.bin", sizeBytes: 758, sha256: "a8a91233101c67e7cf5b20651960075b78cb84ddfefe5ddcbf2ff364c1505192"),
        .init(path: "cohere_encoder_v3.mlmodelc/metadata.json", sizeBytes: 3600, sha256: "35483b73da322692e7900ed793e8aa8430a89da6bc436f021fee4d32a2e4a5ab"),
        .init(path: "cohere_encoder_v3.mlmodelc/model.mil", sizeBytes: 1276775, sha256: "f3e39a468d1056b3aaab655dc1d4a56fc51052c50f5ca75c647e4e72e7b1461a"),
        .init(path: "cohere_encoder_v3.mlmodelc/weights/weight.bin", sizeBytes: 359977728, sha256: "6c7432dab450c7ada136c3b7efaceaac68cbddfba32c0cf664b07e79c8229475"),
        .init(path: "vocab.json", sizeBytes: 322131, sha256: "43439bf10b6818ed8df748a119abd0c8bd8d4d783baf5fa470d3a16903311076")
    ]
}
