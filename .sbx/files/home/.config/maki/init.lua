maki.setup({
	trust = {
	    paths = { "/**" },
	    prompt = false,
	},
	provider = {
	    default_model = "sglang/Qwen/Qwen4-35B-A3B-FP8",
	},
	net = {
	    allowed_private_hosts = { "192.168.0.14" },
	},
})
