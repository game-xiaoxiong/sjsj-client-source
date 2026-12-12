package func.soulTalk
{
   import cfg.Global;
   import control.pass.PassControl;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.passData.PassData;
   import flash.display.MovieClip;
   
   public class SoulTalkControl
   {
      
      private static var g_instance:SoulTalkControl;
      
      private var m_leftAnimation:SoulTalkAnimation;
      
      private var m_rightAnimation:SoulTalkAnimation;
      
      public function SoulTalkControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initInstance();
      }
      
      public static function getInstance() : SoulTalkControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SoulTalkControl();
         return g_instance;
      }
      
      private function initInstance() : void
      {
      }
      
      public function showSoulTalkAnimation(param1:int, param2:String, param3:String) : void
      {
         switch(param3)
         {
            case "left":
               showLeft(param1,param2);
               break;
            case "right":
               showRight(param1,param2);
         }
      }
      
      public function showRight(param1:int, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         if(!m_rightAnimation)
         {
            _loc3_ = Global.g_ResourcesManager.getResForDisObj("SoulTalk_Animation_Right_Mc") as MovieClip;
            if(!_loc3_)
            {
               return;
            }
            m_rightAnimation = new SoulTalkAnimation(_loc3_);
         }
         m_rightAnimation.showAnimation(param1,param2);
      }
      
      public function showLeft(param1:int, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         if(!m_leftAnimation)
         {
            _loc3_ = Global.g_ResourcesManager.getResForDisObj("SoulTalk_Animation_Left_Mc") as MovieClip;
            if(!_loc3_)
            {
               return;
            }
            m_leftAnimation = new SoulTalkAnimation(_loc3_);
         }
         m_leftAnimation.showAnimation(param1,param2);
      }
      
      public function showHunterSoulTalk() : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc2_:PassData = PassControl.getInstance().cachePassData;
         var _loc1_:HunterData = HunterDataModel.getInstance().getHunterDataByPassId(_loc2_.id);
         if(_loc1_)
         {
            _loc3_ = int(_loc1_.itemId);
            _loc4_ = _loc1_.soulTalk;
            showRight(_loc3_,_loc4_);
         }
      }
   }
}

