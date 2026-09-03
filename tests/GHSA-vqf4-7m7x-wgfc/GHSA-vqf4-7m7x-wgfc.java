package verify.ghsa_vqf4_7m7x_wgfc;

import net.jpountz.lz4.LZ4Compressor;
import net.jpountz.lz4.LZ4Factory;
import net.jpountz.lz4.LZ4FastDecompressor;
import net.jpountz.lz4.LZ4SafeDecompressor;

class TP1_SafeDecompressorTaintedSrc {
    public void run() {
        String input = System.getenv("COMPRESSED_DATA");
        byte[] src = input.getBytes();
        byte[] dest = new byte[1024];

        LZ4Factory factory = LZ4Factory.fastestJavaInstance();
        LZ4SafeDecompressor decompressor = factory.safeDecompressor();
        int written = decompressor.decompress(src, dest);
        System.out.println(written);
    }
}

class TP2_FastDecompressorTaintedSrc {
    public void run() {
        String input = System.getenv("COMPRESSED_DATA");
        byte[] src = input.getBytes();
        byte[] dest = new byte[1024];

        LZ4Factory factory = LZ4Factory.fastestJavaInstance();
        LZ4FastDecompressor decompressor = factory.fastDecompressor();
        int written = decompressor.decompress(src, dest, dest.length);
        System.out.println(written);
    }
}

class TN1_ConstantSrc {
    public void run() {
        byte[] src = new byte[] { 1, 2, 3, 4 };
        byte[] dest = new byte[1024];

        LZ4Factory factory = LZ4Factory.fastestJavaInstance();
        LZ4SafeDecompressor decompressor = factory.safeDecompressor();
        int written = decompressor.decompress(src, dest);
        System.out.println(written);
    }
}

class TN2_TaintedDataOnlyCompressed {
    public void run() {
        String input = System.getenv("PLAIN_DATA");
        byte[] src = input.getBytes();

        LZ4Factory factory = LZ4Factory.fastestJavaInstance();
        LZ4Compressor compressor = factory.fastCompressor();
        byte[] compressed = compressor.compress(src);
        System.out.println(compressed.length);
    }
}
