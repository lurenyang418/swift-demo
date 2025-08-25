import Foundation
import SotoS3 

let bucket = "<bucket>"
let ak: String = "<ak>"
let sk: String = "<sk>"
let endpoint: String = "<endpoint>"

let client = AWSClient(
    credentialProvider: .static(
        accessKeyId: ak,
        secretAccessKey: sk
    ),
)
let s3 = S3(client: client, endpoint: endpoint)

struct MyResp: Decodable {
    let id: Int
    let name: String
}

func putGetObject() async throws -> () {
    let text = "Hello Qiniu"
    var buffer = ByteBufferAllocator().buffer(capacity: text.utf8.count)
    buffer.writeString(text)
    let key = "hello.txt"
    _ = try await s3.putObject(
        acl: .publicRead,
        body: .init(buffer: buffer),
        bucket: bucket,
        key: key
    )
    let response = try await s3.getObject(bucket: bucket, key: key)
    var body: ByteBuffer = try await response.body.collect(upTo: .max) 
    let content = body.readString(length: buffer.readableBytes) 
    print("下载内容：\(content!)")
}

try await putGetObject()
