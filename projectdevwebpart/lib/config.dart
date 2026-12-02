const String url = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://localhost:3000',
  );
const getimargeurl=url+"/getimage/";
const loginurl=url+"/user/login";
const getuserbyidurl=url+"/user/getuser/";
const getuserbytokenurl=url+"/user/getuserbytoken/";
const getdeleivrybytokenurl=url+"/user/getdeleivry/";
const getusersurl=url+"/user/getusers/";
const getmoderateursurl=url+"/user/getmoderateurs/";

const checkusername=url+"/user/check-username/";
const checkemail=url+"/user/check-email/";
const checkpromo=url+"/promotion/check-promotionname/";
const addpromourl=url+"/promotion/addpromotiown/";
const modifpromourl=url+"/promotion/modify-promotion/";

const checkbrandurl=url+"/brand/check-brandname/";
const checkdepartement=url+"/departement/check-departementname/";
const checkcolor=url+"/color/check-colorname/";
const checksize=url+"/size/check-sizename/";

const checckpasswordurl=url+"/user/check-password/";

const register=url+"/user/register/";
const adduserurl=url+"/user/adduser/";

const sendcodeurl=url+"/user/sendcode/";

const modifyprofileurl=url+"/user/modify-profile/";
const deletuserurl=url+"/user/deleteuser/";

const getproducts=url+"/product/getproducts/";
const getproductsbyidurl=url+"/product/getproductsbyid/";
const getproductgenurl=url+"/product/getproductsgeneral/";
const getproductsbyidproducturl=url+"/product/getproductbyidprd/";
const getproductslikedurl=url+"/product/getlikedproducts/";
const deleteproductbyidurl=url+"/product/deleteproduct/";
const activateuserurl=url+"/user/activate/";
const forgetpasswordurl=url+"/user/forget-password/";
const modifypasswordurl=url+"/user/modify-password/";
const updateuserstaterurl=url+"/user/update-state/";

const getnmbruserurl=url+"/user/count-users-by-role/";
const getnumberordersbyrole=url+"/order/count-order-by-etat/";

const likeproducturl=url+"/wishlist/addtowishlist/";
const addproducturl=url+"/product/addproduct/";
const getproductimages=url+"/productpicture/getimages/";
const addimageurl=url+"/productpicture/addImage/";
const getcolorsurl=url+"/color/getcolors/";
const deletecolorurl=url+"/color/deletecolor/";
const addcolorurl=url+"/color/addcolor/";
const modifcolorurl=url+"/color/modify-color/";

const getbrandsurl=url+"/brand/getbrands/";
const getbrandscounturl=url+"/brand/getbrandscount/";

const deletbrandurl=url+"/brand/delete-brand/";
const deletcategoryurl=url+"/departement/delete-departement/";

const getdepartementsurl=url+"/departement/getdepartements/";
const getsizesurl=url+"/size/getsizes/";
const deletsizeurl=url+"/size/deletesize/";
const getavisurl=url+"/avis/getavis/";
const getavisuserurl=url+"/avis/getavisiduser/";

const addavisurl=url+"/avis/addavis/";

const addsizeurl=url+"/size/addsize/";
const addfraisurl=url+"/frais/addfrais/";

const getallordesrurl=url+"/order/getorder/";
const getallbyidordesrurl=url+"/order/getallorderssbyiduser/";
const getsalesurl=url+"/order/getorderssales/";

const getallorderurl=url+"/order/getAllorders/";
const getallorderbyetaturl=url+"/order/getAllOrdersbyidbystate/";
const getcmddulr=url+"/order/getcmddulr/";

const getorderbyidurl=url+"/order/getorderById/";
const updateorderurl=url+"/order/update-state/";
const totalsellingpriceurl=url+"/order/total-selling-price/";
const totalprofiturl=url+"/order/total-selling-profit/";
const numberordersurl=url+"/order/count-orders";

const addorderurl=url+"/order/addorder/";
const Subscribeurl=url+"/order/addorder/";
const unsibscrobeurl=url+"/order/addorder/";
const getnumbersubsurl=url+"/Subscription/subscribers/";
const getnumberfollowsurl=url+"/Subscription/follows/";
const getnumberlikesurl=url+"/wishlist/numberlikes/";
const checksubsurl=url+"/subscription/check-following/";
const subsurl=url+"/subscription/addSubscription/";
const removesubsurl=url+"/subscription/removeSubscription/";
const getsubsurl=url+"/subscription/getsubscribers/";
const getfollowsurl=url+"/subscription/getfollowing/";
const getnotificationurl=url+"/notification/getnotification/";
const addcommentaireurl=url+"/commentaire/addcommentaire/";


