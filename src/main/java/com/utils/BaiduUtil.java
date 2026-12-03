package com.utils;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.json.JSONArray;
import org.json.JSONObject;

import com.baidu.aip.ocr.AipOcr;
import com.baidu.aip.bodyanalysis.AipBodyAnalysis;
import com.baidu.aip.imageclassify.AipImageClassify;

/**
* 绫昏鏄?: 
*/

public class BaiduUtil {
	
    /**
     * 鏍规嵁缁忕含搴﹁幏寰楃渷甯傚尯淇℃伅
     * @param lon 绾害
     * @param lat 缁忓害
     * @param coordtype 缁忕含搴﹀潗鏍囩郴
     * @return
     */
    public static Map<String, String> getCityByLonLat(String key, String lng, String lat) {
        String location = lat + "," + lng;
        try {
            //鎷艰url
            String url = "http://api.map.baidu.com/reverse_geocoding/v3/?ak="+key+"&output=json&coordtype=wgs84ll&location="+location;
            String result = HttpClientUtils.doGet(url);
            JSONObject o = new JSONObject(result);
            Map<String, String> area = new HashMap<>();
			area.put("province", o.getJSONObject("result").getJSONObject("addressComponent").getString("province"));
			area.put("city", o.getJSONObject("result").getJSONObject("addressComponent").getString("city"));
			area.put("district", o.getJSONObject("result").getJSONObject("addressComponent").getString("district"));
			area.put("street", o.getJSONObject("result").getJSONObject("addressComponent").getString("street"));
            return area;
        }catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
	     * 鑾峰彇API璁块棶token
	     * 璇oken鏈変竴瀹氱殑鏈夋晥鏈燂紝闇€瑕佽嚜琛岀鐞嗭紝褰撳け鏁堟椂闇€閲嶆柊鑾峰彇.
	     * @param ak - 鐧惧害浜戝畼缃戣幏鍙栫殑 API Key
	     * @param sk - 鐧惧害浜戝畼缃戣幏鍙栫殑 Securet Key
	     * @return assess_token
	     */
    public static String getAuth(String ak, String sk) {
        // 鑾峰彇token鍦板潃
        String authHost = "https://aip.baidubce.com/oauth/2.0/token?";
        String getAccessTokenUrl = authHost
                // 1. grant_type涓哄浐瀹氬弬鏁?
                + "grant_type=client_credentials"
                // 2. 瀹樼綉鑾峰彇鐨?API Key
                + "&client_id=" + ak
                // 3. 瀹樼綉鑾峰彇鐨?Secret Key
                + "&client_secret=" + sk;
        try {
            URL realUrl = new URL(getAccessTokenUrl);
            // 鎵撳紑鍜孶RL涔嬮棿鐨勮繛鎺?
            HttpURLConnection connection = (HttpURLConnection) realUrl.openConnection();
            connection.setRequestMethod("GET");
            connection.connect();
            // 鑾峰彇鎵€鏈夊搷搴斿ご瀛楁
            Map<String, List<String>> map = connection.getHeaderFields();
            // 閬嶅巻鎵€鏈夌殑鍝嶅簲澶村瓧娈?
            for (String key : map.keySet()) {
                System.err.println(key + "--->" + map.get(key));
            }
            // 瀹氫箟 BufferedReader杈撳叆娴佹潵璇诲彇URL鐨勫搷搴?
            BufferedReader in = new BufferedReader(new InputStreamReader(connection.getInputStream()));
            String result = "";
            String line;
            while ((line = in.readLine()) != null) {
                result += line;
            }
            /**
             * 杩斿洖缁撴灉绀轰緥
             */
            System.err.println("result:" + result);
            org.json.JSONObject jsonObject = new org.json.JSONObject(result);
            String access_token = jsonObject.getString("access_token");
            return access_token;
        } catch (Exception e) {
            System.err.printf("鑾峰彇token澶辫触锛?);
            e.printStackTrace(System.err);
        }
        return null;
    }

    //璁剧疆APPID/AK/SK
    public static final String APP_ID = "${BAIDU_APP_ID}";
    public static final String API_KEY = "${BAIDU_API_KEY}";
    public static final String SECRET_KEY = "${BAIDU_SECRET_KEY}";
    private static AipOcr ocrClient = null;

    /**
     * 璇嗗埆鍥剧墖涓婄殑鏂囨湰鍐呭锛岃浆鎴愭枃瀛楀瓧绗︿覆杩斿洖
     * @param imagePath 鍥剧墖鏂囦欢鐨勮矾寰?
     */
    public static String generalString(String imagePath, boolean isNewline){
        try{
            HashMap<String, String> options = new HashMap<String, String>();
            options.put("language_type", "CHN_ENG"); //CHN_ENG:涓嫳鏂囨贩鍚堬紝 ENG:鑻辨枃
            options.put("detect_direction", "true"); //鏄惁妫€娴嬪浘鍍忔湞鍚戯紝榛樿涓嶆娴嬶紝鍗筹細false
            options.put("detect_language", "true"); //鏄惁妫€娴嬭瑷€锛岄粯璁や笉妫€娴嬨€?
            options.put("probability", "false"); //鏄惁杩斿洖璇嗗埆缁撴灉涓瘡涓€琛岀殑缃俊搴?
            //閫氱敤鏂囧瓧璇嗗埆
            if(ocrClient==null) {
                ocrClient = new AipOcr(APP_ID, API_KEY, SECRET_KEY);
                ocrClient.setConnectionTimeoutInMillis(5000);
                ocrClient.setSocketTimeoutInMillis(60000);
            }
            JSONObject jsonObject = ocrClient.basicAccurateGeneral(imagePath, options);
            String result = mergeString(jsonObject, isNewline);
            return result;
        }catch(Exception ex){
            ex.printStackTrace();
        }
        return null;
    }


    private static String mergeString(JSONObject jsonObject, boolean isNewline){
        if(jsonObject == null){
            return "";
        }

        if(jsonObject.has("words_result") && jsonObject.has("words_result_num")){
            int wordsResultNum = jsonObject.getInt("words_result_num");
            if(wordsResultNum > 0){
                StringBuilder sb = new StringBuilder();

                JSONArray jsonArray = jsonObject.getJSONArray("words_result");
                int len = jsonArray.length();
                for(int i=0;i<len;i++) {
                    JSONObject obj = (JSONObject)jsonArray.get(i);
                    if(isNewline){
                        sb.append(obj.get("words") + "\n");
                    }else{
                        sb.append(obj.get("words"));
                    }
                }
                return sb.toString();
            }
        }else{
            return jsonObject.toString();
        }
        return null;
    }

    public static JSONObject animalDetect(String imgPath) {
        //鍒濆鍖?
        AipImageClassify aic = new AipImageClassify(APP_ID, API_KEY, SECRET_KEY);
        //杩斿洖JSON鏍煎紡鐨勬暟鎹?
        HashMap<String, String> params = new HashMap<String, String>();
        params.put("baike_num", "1");
        JSONObject res = aic.animalDetect(imgPath, params);
        System.out.println(res.toString(2));
        return res;
    }

    public static JSONObject dishDetect(String imgPath) {
        //鍒濆鍖?
        AipImageClassify aic = new AipImageClassify(APP_ID, API_KEY, SECRET_KEY);
        //杩斿洖JSON鏍煎紡鐨勬暟鎹?
        HashMap<String, String> params = new HashMap<String, String>();
        params.put("baike_num", "1");
        JSONObject res = aic.dishDetect(imgPath, params);
        System.out.println(res.toString(2));
        return res;
    }

    public static JSONObject plantDetect(String imgPath) {
        //鍒濆鍖?
        AipImageClassify aic = new AipImageClassify(APP_ID, API_KEY, SECRET_KEY);
        //杩斿洖JSON鏍煎紡鐨勬暟鎹?
        HashMap<String, String> params = new HashMap<String, String>();
        params.put("baike_num", "1");
        JSONObject res = aic.plantDetect(imgPath, params);
        System.out.println(res.toString(2));
        return res;
    }

    public static JSONObject advancedGeneral(String imgPath) {
        //鍒濆鍖?
        AipImageClassify aic = new AipImageClassify(APP_ID, API_KEY, SECRET_KEY);
        //杩斿洖JSON鏍煎紡鐨勬暟鎹?
        HashMap<String, String> params = new HashMap<String, String>();
        params.put("baike_num", "1");
        JSONObject res = aic.advancedGeneral(imgPath, params);
        System.out.println(res.toString(2));
        return res;
    }
    
    public static JSONObject carDetect(String imgPath) {
        //鍒濆鍖?
        AipImageClassify aic = new AipImageClassify(APP_ID, API_KEY, SECRET_KEY);
        //杩斿洖JSON鏍煎紡鐨勬暟鎹?
        HashMap<String, String> params = new HashMap<String, String>();
        params.put("baike_num", "1");
        JSONObject res = aic.carDetect(imgPath, params);
        System.out.println(res.toString(2));
        return res;
    }

    public static JSONObject bodyNum(String imgPath) {
        //鍒濆鍖?
        AipBodyAnalysis aba = new AipBodyAnalysis(APP_ID, API_KEY, SECRET_KEY);
        //杩斿洖JSON鏍煎紡鐨勬暟鎹?
        HashMap<String, String> params = new HashMap<String, String>();
        JSONObject res = aba.bodyNum(imgPath, params);
        System.out.println(res.toString(2));
        return res;
    }
}
