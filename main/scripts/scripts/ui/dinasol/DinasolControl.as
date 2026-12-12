package ui.dinasol
{
   import cfg.Global;
   import cookie.CacheData;
   import data.GameData;
   import func.chengong.ChenGongController;
   import func.halloween2013.HalloweenModule;
   import func.pumpkinCity.PumpkinCityModule;
   import net.protocol.fishinginsongjiang.FishingInSongJiangSend;
   import net.protocol.springsignin.SpringSignInSend;
   import ui.godcatch.GodCatchControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.DateManage;
   
   public class DinasolControl
   {
      
      private static var m_instance:DinasolControl;
      
      private var m_dinasolPost:DinasolPost;
      
      private var m_level3liuShan:Level3LiuChan;
      
      private var m_pkkingPost:PKKingPost;
      
      private var m_zhujianPost:ZhuJianPost;
      
      public function DinasolControl()
      {
         super();
      }
      
      public static function get instance() : DinasolControl
      {
         if(m_instance == null)
         {
            m_instance = new DinasolControl();
         }
         return m_instance;
      }
      
      public function openDinasolPostPaper() : void
      {
         if(m_dinasolPost == null)
         {
            m_dinasolPost = new DinasolPost();
         }
         m_dinasolPost.show();
      }
      
      public function openLevel3LiuShanPostPaper() : void
      {
         if(m_level3liuShan == null)
         {
            m_level3liuShan = new Level3LiuChan();
         }
         m_level3liuShan.show();
      }
      
      public function openpkkingPost() : void
      {
         if(m_pkkingPost == null)
         {
            m_pkkingPost = new PKKingPost();
         }
         m_pkkingPost.show();
      }
      
      public function openSpringGPReward() : void
      {
         onShowTree();
         ChenGongController.instance;
         GodCatchControl.instance;
         SpringSignInSend.requestSignInInfo();
         HalloweenModule.getInstance().requestHalloweenData();
         PumpkinCityModule.getInstance().requestPumpkinCityData();
         FishingInSongJiangSend.requestFoodFinishingData();
      }
      
      public function onShowTree() : void
      {
         if(GameData.me.maxSoulLevel < 30)
         {
            return;
         }
         var _loc2_:int = int(CacheData.getInstance().ghostpumpkin);
         var _loc1_:Number = Number(DateManage.getFutureDay(4).dateUTC);
         if(_loc2_ == _loc1_)
         {
            return;
         }
         CacheData.getInstance().ghostpumpkin = _loc1_;
      }
      
      public function openZhuJianPost() : void
      {
         if(m_zhujianPost == null)
         {
            m_zhujianPost = new ZhuJianPost();
         }
         m_zhujianPost.show();
      }
      
      public function showFirstLogin() : void
      {
         if(GameData.me.maxSoulLevel >= 30)
         {
            onPlayeStory(500040);
         }
      }
      
      private function onLoginStoryOver(param1:NewStoryEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onLoginStoryOver);
         switch(_loc2_ - 500040)
         {
            default:
               return;
         }
      }
      
      private function onShowLoginMovieEnd(param1:String) : void
      {
         var _loc2_:String = param1;
         if("Anniversary2MovieClip" === _loc2_)
         {
            showRefresh();
         }
      }
      
      private function onPlayeStory(param1:int) : void
      {
         Global.g_LocalEvents.addEventListener("STORY_OVER",onLoginStoryOver);
         NewStoryModule.getInstance().startStory(param1);
      }
      
      private function showRefresh() : void
      {
      }
   }
}

