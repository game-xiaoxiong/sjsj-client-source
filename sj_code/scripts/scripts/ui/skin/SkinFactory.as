package ui.skin
{
   import cfg.GlobalResource;
   import control.load.ResetBitmap;
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class SkinFactory
   {
      
      public function SkinFactory()
      {
         super();
      }
      
      public static function createGraphicButtonSkin(param1:EdgeMetrics, param2:DisplayObject, param3:DisplayObject, param4:DisplayObject, param5:DisplayObject = null, param6:DisplayObject = null, param7:DisplayObject = null, param8:DisplayObject = null, param9:DisplayObject = null) : StatefulSkinBase
      {
         var _loc10_:TplGraphicButtonSkin = new TplGraphicButtonSkin(param1);
         _loc10_.upState = param2;
         _loc10_.overState = param3;
         _loc10_.downState = param4;
         _loc10_.disabledState = param5;
         _loc10_.selectedUpState = param6;
         _loc10_.selectedOverState = param7;
         _loc10_.selectedDownState = param8;
         _loc10_.selectedDisabledState = param9;
         return _loc10_;
      }
      
      public static function createFilterGraphicButtonSkin(param1:EdgeMetrics, param2:DisplayObject) : StatefulSkinBase
      {
         return new TplColorMatrixFilterButtonSkin(param1,param2);
      }
      
      public static function createSoulItemSkin(param1:EdgeMetrics, param2:ResetBitmap) : StatefulSkinBase
      {
         return new SoulItemSkin(param1,param2);
      }
      
      public static function blueBtnSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Reward_Button_Up","SJ_Reward_Button_Over");
      }
      
      public static function blueCloseBtnSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Common_CloseButton_Blue_Up","SJ_Common_CloseButton_Blue_Over");
      }
      
      public static function prePageSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Common_PageUp_Up","SJ_Common_PageUp_Over");
      }
      
      public static function nextPageSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Common_PageDown_Up","SJ_Common_PageDown_Over");
      }
      
      public static function maxPrePageSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Common_MaxPrevPage_Up","SJ_Common_MaxPrevPage_Over");
      }
      
      public static function maxNextPageSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Common_MaxNextPage_Up","SJ_Common_MaxNextPage_Over");
      }
      
      public static function allInSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Character_Exp_Allin_Up","SJ_Character_Exp_Allin_Over");
      }
      
      public static function lockBtnSkin() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_ShortCut_Lockstitch_Up","SJ_ShortCut_Lockstitch_Over");
      }
      
      public static function dreamCloseBtn() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_Dream_Close_Up","SJ_Dream_Close_Over");
      }
      
      public static function rechargeBtn() : GetButtonSkin
      {
         return new GetButtonSkin("NSJ_Mall_BtnRecharge_Up_Png","NSJ_Mall_BtnRecharge_Over_Png");
      }
      
      public static function broodingBtn() : GetButtonSkin
      {
         return new GetButtonSkin("SJ_SuperGphone_BtnPet_Up","SJ_SuperGphone_BtnPet_Over");
      }
      
      public static function dreamHandleSkin() : GetBtnSkin_UpSel
      {
         return new GetBtnSkin_UpSel("SJ_Dream_Choose_BtnUp","SJ_Dream_Choose_BtnOver");
      }
      
      public static function commonTabSkin() : CommonTabBtnSkin
      {
         var _loc1_:CommonTabBtnSkin = new CommonTabBtnSkin();
         var _loc2_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.NEW_TAB_UNCHECKED);
         var _loc3_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.NEW_TAB_CHECKED);
         _loc1_.setDisplayObject(_loc2_,_loc3_,null);
         return _loc1_;
      }
      
      public static function commonBtnSkin() : CommonTabBtnSkin
      {
         var _loc1_:CommonTabBtnSkin = new CommonTabBtnSkin();
         var _loc2_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.NEW_BUTTON_UP);
         var _loc3_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.NEW_BUTTON_Over);
         _loc1_.setDisplayObject(_loc2_,_loc3_,null);
         return _loc1_;
      }
      
      public static function arrowBtnSkin() : CommonTabBtnSkin
      {
         var _loc1_:CommonTabBtnSkin = new CommonTabBtnSkin();
         var _loc2_:DisplayObject = UIFactory.getBitmap("NSJ_Task_BtnArrow_Up_Png");
         var _loc3_:DisplayObject = UIFactory.getBitmap("NSJ_Task_BtnArrow_Over_Png");
         _loc1_.setDisplayObject(_loc2_,_loc3_,null);
         return _loc1_;
      }
      
      public static function petFollowBtnSkin() : CommonTabBtnSkin
      {
         var _loc1_:CommonTabBtnSkin = new CommonTabBtnSkin();
         var _loc2_:DisplayObject = UIFactory.getBitmap("SJ_SuperGphone_FollowBtn_Up");
         var _loc3_:DisplayObject = UIFactory.getBitmap("SJ_SuperGphone_FollowBtn_Over");
         var _loc4_:DisplayObject = UIFactory.getBitmap("SJ_SuperGphone_FollowBtn_SelUp");
         var _loc5_:DisplayObject = UIFactory.getBitmap("SJ_SuperGphone_FollowBtn_SelOver");
         _loc1_.setDisplayObject(_loc2_,_loc3_,_loc4_,_loc5_);
         return _loc1_;
      }
      
      public static function pageTabSkin() : GetCheckBoxSkin
      {
         return new GetCheckBoxSkin("SJ_Common_PageSel_up","SJ_Common_PageSel_Over","SJ_Common_PageSel_Selected");
      }
      
      public static function vipRechargeSkin() : GetCheckBoxSkin
      {
         return new GetCheckBoxSkin("SJ_SuperGphone_ButtonUp","SJ_SuperGphone_ButtonOver","SJ_SuperGphone_ButtonSel");
      }
      
      public static function loginInputSkin() : SkinComponent
      {
         return new SkinComponent("Login_Input",new EdgeMetrics(5,2,5,1));
      }
      
      public static function maleRoleSkin() : SelMovieClipSkin
      {
         return new SelMovieClipSkin("CreateRole_Male");
      }
      
      public static function FemaleRoleSkin() : SelMovieClipSkin
      {
         return new SelMovieClipSkin("CreateRole_Female");
      }
      
      public static function dreamChooseSkin() : SelMovieClipSkin
      {
         return new SelMovieClipSkin("SJ_Dream_DreamNameBtn");
      }
      
      public static function dreamXXSkin() : SelMovieClipSkin
      {
         return new SelMovieClipSkin("BtnSkin_Dream_XX");
      }
      
      public static function newsPaperBar() : SelMovieClipSkin
      {
         return new SelMovieClipSkin("SJ_NewsPaper_Button");
      }
      
      public static function postNewsPaperBar() : SelMovieClipSkin
      {
         return new SelMovieClipSkin("SJ_PostNewspaper_Btn");
      }
      
      public static function diceSkin() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("CreateRole_Dice");
      }
      
      public static function starButtonSkin() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("Login_StarGame_btn");
      }
      
      public static function DropDownArrow() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("Login_DropDownArrow");
      }
      
      public static function FavoritesBtnSkin() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("Login_Favorites");
      }
      
      public static function RegistBtnSkin() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("Login_Regist_ Button");
      }
      
      public static function RegistBackBtnSkin() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("Login_Regist_ Back");
      }
      
      public static function rewardCloseSkin() : OverMovieClipSkin
      {
         return new OverMovieClipSkin("SJ_Reward_CloseBtn");
      }
      
      public static function getServerSkin(param1:int) : SelectServerSkin
      {
         switch(param1)
         {
            case 1:
               return new SelectServerSkin("SelectServer_Near_Up","SelectServer_Near_Over");
            case 2:
               return new SelectServerSkin("SelectServer_Friends_Up","SelectServer_Friends_Over");
            case 3:
               return new SelectServerSkin("SelectServer_Common_Up","SelectServer_Common_Over");
            default:
               return null;
         }
      }
   }
}

