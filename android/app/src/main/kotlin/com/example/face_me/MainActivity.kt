
package com.example.face_me

// import androidx.annotation.NonNull

//import io.flutter.embedding.android.FlutterActivity


import android.Manifest
import android.app.Fragment
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.hardware.Camera
import android.hardware.camera2.CameraAccessException
import android.hardware.camera2.CameraManager
import android.media.ImageReader
import android.os.Build
import android.util.Size
import android.view.Surface
import android.widget.ImageView
import androidx.annotation.NonNull

import com.cyberlink.faceme.*
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.*


// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel


class MainActivity : FlutterActivity(),ImageReader.OnImageAvailableListener {
    val CHANNEL = "flutter.native/helper"
    private val cameraRequest = 1888
    lateinit var imageView: ImageView
    val bitmapList = ArrayList<Bitmap>()

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == cameraRequest) {
//            bitmapList[] = ArrayList<Bitmap>()
            bitmapList.clear()
            val photo: Bitmap = data?.extras?.get("data") as Bitmap
            bitmapList.add(photo)
            imageView.setImageBitmap(photo)
                                 val faceMeRecognizer = FaceMeRecognizer();
                     val recognizer = FaceMeRecognizer();
                     val recognizerConfig = RecognizerConfig();
                     recognizerConfig.preference = EnginePreference.PREFER_NONE
                     recognizerConfig.detectionModelSpeedLevel = DetectionModelSpeedLevel.DEFAULT
                     recognizerConfig.maxDetectionThreads = 2
                     recognizerConfig.extractionModelSpeedLevel = ExtractionModelSpeedLevel.VERY_HIGH
                     recognizerConfig.maxExtractionThreads = 2
                     recognizerConfig.mode = RecognizerMode.IMAGE
                     recognizerConfig.maxFrameHeight = 1280
                     recognizerConfig.maxFrameWidth = 720
                     recognizerConfig.minFaceWidthRatio = 0.15f
                     val results= faceMeRecognizer.initializeEx(recognizerConfig)
                     println("the result is: $results");

                          faceMeRecognizer.setExtractionOption(
                         ExtractionOption.DETECTION_SPEED_LEVEL, DetectionSpeedLevel.PRECISE)
                         faceMeRecognizer.setExtractionOption(
                         ExtractionOption.DETECTION_OUTPUT_ORDER,
                         DetectionOutputOrder.CONFIDENCE)
                         faceMeRecognizer.setExtractionOption(
                         ExtractionOption.DETECTION_MODE, DetectionMode.NORMAL);



                     val extractConfig = ExtractConfig()
                     extractConfig.extractBoundingBox = true
                     extractConfig.extractFeature = false
                     extractConfig.extractAge = true
                     extractConfig.extractGender = false
                     extractConfig.extractEmotion = false
                     extractConfig.extractPose = false
                     extractConfig.extractOcclusion = true
                     faceMeRecognizer.setExtractionOption(
                     ExtractionOption.DETECTION_SPEED_LEVEL, DetectionSpeedLevel.PRECISE);
                     faceMeRecognizer.setExtractionOption(
                     ExtractionOption.DETECTION_OUTPUT_ORDER,
                     DetectionOutputOrder.CONFIDENCE);
                     faceMeRecognizer.setExtractionOption(
                     ExtractionOption.DETECTION_MODE, DetectionMode.NORMAL);


                     val counts=faceMeRecognizer.extractFace(extractConfig,bitmapList) ;
            startActivityForResult(data, cameraRequest)
            println("the count of user is: $counts");
        }

    }

    fun getCameraInstance(): Camera? {
        return try {
            Camera.open() // attempt to get a Camera instance
        } catch (e: Exception) {
            // Camera is not available (in use or does not exist)
            null // returns null if camera is unavailable
        }
    }
    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String?>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        //TODO show live camera footage
        if (grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
            //TODO show live camera footage
            setFragment()
        } else {
            finish()
        }
    }
    var previewHeight = 0;
    var previewWidth = 0
    var sensorOrientation = 0;
    //TODO fragment which show llive footage from camera
    protected fun setFragment() {
     val   manager =
         getSystemService(Context.CAMERA_SERVICE) as CameraManager
        var cameraId: String? = null
        try {
            cameraId = manager.cameraIdList[1]
        } catch (e: CameraAccessException) {
            e.printStackTrace()
        }
        val fragment: Fragment
        val camera2Fragment = CameraConnectionFragment.newInstance(
            object :
                CameraConnectionFragment.ConnectionCallback {
                override fun onPreviewSizeChosen(size: Size?, rotation: Int) {
                    previewHeight = size!!.height
                    previewWidth = size.width
                    sensorOrientation = rotation - getScreenOrientation()
                }
            },
            this,
            R.layout.camera_fragment,
            Size(640, 480)
        )
        camera2Fragment.setCamera(cameraId)
//        val fragmentManager: FragmentManager = activity.fragmentManager
//        val fragmentTransaction: FragmentTransaction = fragmentManager.beginTransaction()
//        fragmentTransaction.replace(R.id.container,camera2Fragment,"tag")
//        fragmentTransaction.addToBackStack(null);
//        fragmentTransaction.commit();
//        (context as AppCompatActivity).getSupportFragmentManager().beginTransaction()
//            .replace(R.id.container, fragment()).commit()
        fragmentManager.beginTransaction().replace(R.id.container, camera2Fragment).commit()
    }
    protected fun getScreenOrientation(): Int {
        return when (windowManager.defaultDisplay.rotation) {
            Surface.ROTATION_270 -> 270
            Surface.ROTATION_180 -> 180
            Surface.ROTATION_90 -> 90
            else -> 0
        }
    }

     override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
         super.configureFlutterEngine(flutterEngine)
//       setContentView(R.layout.activity_main)
       MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler{

             call, result ->

             when {
                     call.method.equals("changeColor") -> {

//                     if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
//                         if (checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_DENIED
//                         ) {
//                             val permission = arrayOf(
//                                 Manifest.permission.CAMERA
//
//                             )
//                             requestPermissions(permission, 1122)
//                         } else {
//                             setFragment()
//                             //TODO show live camera footage
//
//                         }
//                     }else {  setFragment()
//                         //TODO show live camera footage
//                     }

                     val licenseKey =
                         " HWf7hrBjU6auz1tE5PIBuwyIWoXHab0ZScKL6Bgf";
//                         "pKRMQP5irhCR1Lpgw82INo0UbtNN6D4Yq3v2SHf2"

//                     val bytes = call.arguments;
//
//                     val charset = Charsets.UTF_8
//                     val dataString=call.arguments.toString()
//                     val  emptyArray=dataString.toByteArray(charset)
//
//                     print("the emptry array is: $emptyArray");
//                     println("the bytes are: $bytes");
//                   val data=  FaceMeSdk.initialize(context, licenseKey)
                println("helloo dude: ");
                       println(call.arguments);

//                     val cameraIntent = Intent(MediaStore.ACTION_IMAGE_CAPTURE)
//
//                     startActivityForResult(cameraIntent, cameraRequest)


//                     val testByte =call.argument<String>("bytes");


//                     var argData = call.argument<ByteArray>("bytes");
////                     val length: Int= argData?.count() ?: 1;
////                     println("the arguments data : $argData" );
////                     println("the length i found is: $length");
////                     val arrayInputStream = ByteArrayInputStream(argData as ByteArray?)
////                     println("testing:");
////                     println(arrayInputStream)
////                     val bitmap = BitmapFactory.decodeStream(arrayInputStream);
////                     val bmp: Bitmap = BitmapFactory.decodeByteArray(argData, 0, 1)
////                     println("the bmp is : $bmp");
//                     val out = ByteArrayOutputStream()
//                     val yuvImage = YuvImage(
//                         argData,
//                         400,
//                         500,
//                         500,
//                         null
//                     )
//                     yuvImage.compressToJpeg(
//                         Rect(
//                             0,
//                             0,
//                             500,
//                             500,
//                         ), 90, out
//                     )
//                     val imageBytes: ByteArray = out.toByteArray()
//                     val bitmap: Bitmap =
//                         BitmapFactory.decodeByteArray(imageBytes, 0, imageBytes.size)
//
//
//                     out.flush()
//                     out.close()
//                     val bitmapArray: ArrayList<Bitmap> = ArrayList<Bitmap>();
////                     bitmapArray.add(bitmap);
//                     println(data);
//                     var licenseManager=LicenseManager();
//
//                    val  rew=licenseManager.initialize(licenseKey);
//                     println("hello res: $rew")
//                     val res = licenseManager.registerLicense();
//                     println("helo: $res")
//
//                     val faceMeRecognizer = FaceMeRecognizer();
//                     val recognizer = FaceMeRecognizer();
//                     val recognizerConfig = RecognizerConfig();
//                     recognizerConfig.preference = EnginePreference.PREFER_NONE
//                     recognizerConfig.detectionModelSpeedLevel = DetectionModelSpeedLevel.DEFAULT
//                     recognizerConfig.maxDetectionThreads = 2
//                     recognizerConfig.extractionModelSpeedLevel = ExtractionModelSpeedLevel.VERY_HIGH
//                     recognizerConfig.maxExtractionThreads = 2
//                     recognizerConfig.mode = RecognizerMode.IMAGE
//                     recognizerConfig.maxFrameHeight = 1280
//                     recognizerConfig.maxFrameWidth = 720
//                     recognizerConfig.minFaceWidthRatio = 0.15f
//                     val results= faceMeRecognizer.initializeEx(recognizerConfig)
//                     println("the result is: $results");
//
//                          faceMeRecognizer.setExtractionOption(
//                         ExtractionOption.DETECTION_SPEED_LEVEL, DetectionSpeedLevel.PRECISE)
//                         faceMeRecognizer.setExtractionOption(
//                         ExtractionOption.DETECTION_OUTPUT_ORDER,
//                         DetectionOutputOrder.CONFIDENCE)
//                         faceMeRecognizer.setExtractionOption(
//                         ExtractionOption.DETECTION_MODE, DetectionMode.NORMAL);
//
//
//
//                     val extractConfig = ExtractConfig()
//                     extractConfig.extractBoundingBox = true
//                     extractConfig.extractFeature = false
//                     extractConfig.extractAge = true
//                     extractConfig.extractGender = false
//                     extractConfig.extractEmotion = false
//                     extractConfig.extractPose = false
//                     extractConfig.extractOcclusion = true
//                     faceMeRecognizer.setExtractionOption(
//                     ExtractionOption.DETECTION_SPEED_LEVEL, DetectionSpeedLevel.PRECISE);
//                     faceMeRecognizer.setExtractionOption(
//                     ExtractionOption.DETECTION_OUTPUT_ORDER,
//                     DetectionOutputOrder.CONFIDENCE);
//                     faceMeRecognizer.setExtractionOption(
//                     ExtractionOption.DETECTION_MODE, DetectionMode.NORMAL);
//
//                     val bitmapList = ArrayList<Bitmap>()
////                     bitmapList.add(bitmap)
//                     val counts=faceMeRecognizer.extractFace(extractConfig,bitmapList) ;
////                     faceMeRecognizer.ExtractFace(extractConfig, );
////                     println("the bit map array found is : $bitmapArray");
//
//                     result.success("success");
//
////                     val featureScheme = faceMeRecognizer.featureScheme
////                     val faceMeDataManager = FaceMeDataManager()
////                    val rep = faceMeDataManager.initializeEx(faceMeRecognizer.featureScheme)
////                     println("initializerEx: $rep")
//
////                     val  faceCount=counts;
//                     var faceInfos: List<FaceInfo?>
//                     var faceLandmarks: List<FaceLandmark?>
//                     var faceFeatures: List<FaceFeature?>
//                     var faceAttributes: List<FaceAttribute?>
//
//
//                     var i = 0;
//                     val filteredMap: HashMap<String, ArrayList<String>> = HashMap();
//                     val list: ArrayList<FaceInfo> = ArrayList<FaceInfo>();
//                     val stringlist: ArrayList<String> = ArrayList<String>();
//                     var faceIn: FaceInfo;
////                     while (i <= counts) {
////                         println(i);
////
////
////                         faceIn = faceMeRecognizer.getFaceInfo(0, i);
//////                        boundingBox = faceIn.boundingBox;
////
////                         stringlist.add(faceIn.toString());
////                         filteredMap.put(key="faceiNFO",value=stringlist)
//////
////                         i++;
////                     }
////
//                    result.success(filteredMap);
//                     fun main(args : Array<String>) {
//                         val marks = arrayOf(80,85,60,90,70)
//                         for(item in marks){
//                             println(item)
//                         }
//                     }


                     }


                 }

             }
         }

    override fun onImageAvailable(reader: ImageReader?) {
        TODO("Not yet implemented")
        reader?.acquireLatestImage()?.close()
    }


}

