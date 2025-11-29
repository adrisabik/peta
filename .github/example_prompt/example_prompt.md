# Example Prompts for GitHub Copilot (with note support)

Every command supports:

note: "Hint tambahan yang membantu Copilot memahami konteks"

## 1. Create Simple Feature

/create-feature-simple feature_name=user state_management=cubit HTTP_METHOD=GET API_ENDPOINT=/users note="menggunakan pagination kalau bisa"

## 2. Create List Feature

/create-feature-list feature_name=product note="buat item card lebih minimalis"

## 3. Create Form Feature

/create-feature-form feature_name=register note="validasi wajib lengkap"

## 4. Generate Model Only

/generate-model 
feature_name=login 
model_fields="token:string; expiredAt:DateTime" note="pastikan camelCase"

## 5. Generate Service Only

/generate-service 
feature_name=profile 
HTTP_METHOD=GET 
API_ENDPOINT=/user/update 
return_type=String 
note="gunakan try-catch standar"

## 6. Generate Cubit Only

/generate-cubit feature_name=settings note="buat cubit dengan initial data kosong"

## 7. Generate Bloc Only

/generate-bloc feature_name=order note="gunakan event onFetch dan onRefresh"

## 8. Generate UI Only

/generate-ui feature_name=dashboard note="gunakan LayoutBuilder"

## 9. Extend Service

/extend-service feature_name=product function_name=deleteProduct HTTP_METHOD=DELETE API_ENDPOINT=/products/{id} note="gunakan path param"

## 10. Extend Service + Models

/extend-service-with-models feature_name=report note="response model pakai list"

## 11. Extend Repository

/extend-repository feature_name=order function_name=cancelOrder ServiceFunction=cancelOrder note="mapping jangan lupa"

## 12. Add Endpoint (Shortcut)

/add-endpoint feature_name=user function_name=getDetail HTTP_METHOD=GET API_ENDPOINT=/users/{id} logic_type=cubit note="buat state loading"

## 13. Add Model

/add-model 
feature_name=invoice 
model_fields="id:int; amount:double; createdAt:DateTime" note="tanggal pakai DateTime.parse"

## 14. Add Cubit

/add-cubit feature_name=theme note="buat state isDarkMode"

## 15. Add Bloc

/add-bloc feature_name=history note="gunakan sealed classes"

## 16. Add UI

/add-ui feature_name=welcome note="gunakan Column + spacing"

## 17. Slice UI

/slice-ui-page feature_name=home FIGMA_DETAILS="ada card, list, header" note="ikuti grid size 16px"

## 18. Integrate Multiple Endpoints

/integrate-api-multiple-endpoints feature_name=payment logic_type=cubit 
endpoints="createPayment: POST /payments
getPaymentDetail: GET /payments/{id}
cancelPayment: DELETE /payments/{id}"
note="responsenya gunakan 3 model berbeda"

## 19. Add endpoint across service + repo + logic.

/extend-feature-endpoint
feature_name: forgot_password
function_name: postForgotPasswordRequest
HTTP_METHOD: POST
API_ENDPOINT: /forgot-password/request
logic_type: cubit
note: "payload {user_email: String}, return String from BaseResponse.message. Place all generated files inside forgot_password_* folders."