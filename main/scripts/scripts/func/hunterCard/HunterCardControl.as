package func.hunterCard
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.tiangou.MoonFlyAnimationPanel;
   import ui.activity.PromptMsgCanCallBack;
   
   public class HunterCardControl
   {
      
      private static var g_instance:HunterCardControl;
      
      private var m_itemIndex:int;
      
      public function HunterCardControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : HunterCardControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new HunterCardControl();
         return g_instance;
      }
      
      public function get itemIndex() : int
      {
         return m_itemIndex;
      }
      
      public function destroy() : void
      {
         g_instance = null;
      }
      
      public function showAnimation(param1:PropBaseData) : void
      {
         var _loc2_:MoonFlyAnimationPanel = new MoonFlyAnimationPanel();
         m_itemIndex = param1.index;
         _loc2_.show();
      }
      
      public function showRewardDialog() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBaseData = null;
         var _loc4_:Array = [300057,300058,300059,300060,300061];
         var _loc5_:String = "鲁肃送你猎人制服,记得去装扮屋查看哦";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
         _loc3_.yesLabel = "确认";
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc1_ = GameData.g_propList.getProp(_loc4_[_loc2_]);
            _loc3_.pustProp(_loc1_);
            _loc2_++;
         }
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
   }
}

