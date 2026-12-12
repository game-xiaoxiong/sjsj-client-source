package func.orbmentTask
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class OrbmentTaskCountryItem
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGetReward:F_button;
      
      private var m_mcRewardVec:Vector.<F_absGrid>;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_id:int;
      
      private var m_btnBossHead:F_button;
      
      private var m_mcBossHead:MovieClip;
      
      public function OrbmentTaskCountryItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:PropBaseData = null;
         var _loc1_:OneOrbmentTask = OrbmentTaskConfig.getInstance().getOneOrbmentTask(this.m_id);
         m_btnGetReward = new F_button(m_content["fla_btnGetReward"] as SimpleButton);
         m_mcRewardVec = new Vector.<F_absGrid>();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_mcRewardVec.push(new F_absGrid(_loc3_,m_content["fla_mcReward" + (_loc3_ + 1)] as MovieClip));
            _loc2_ = _loc1_.getRewardByIndex(_loc3_);
            if(_loc2_)
            {
               _loc4_ = GameData.g_propList.getProp(_loc2_.id);
               if(_loc4_)
               {
                  _loc4_.curHeapNum = _loc2_.count;
                  m_mcRewardVec[_loc3_].addOrUpdateIcon(_loc4_);
               }
            }
            _loc3_++;
         }
         m_btnSelect = m_content["fla_btnSelect"] as SimpleButton;
         m_mcHasGet = m_content["fla_mcHasGet"] as MovieClip;
         m_btnBossHead = new F_button(m_content["fla_btnBossHead"] as SimpleButton);
         m_mcBossHead = m_content["fla_mcBossHead"] as MovieClip;
         m_mcBossHead.gotoAndStop(this.m_id);
         m_mcBossHead.mouseEnabled = false;
         m_mcBossHead.mouseChildren = false;
         this.m_btnGetReward.addEventListener("click",onGetReward);
         this.m_btnSelect.addEventListener("click",onSelect);
         m_btnBossHead.addEventListener("click",onSelect);
      }
      
      public function refresh() : void
      {
         var _loc1_:int = OrbmentTaskModule.getInstance().getRewardStateByCountry(this.m_id);
         switch(_loc1_)
         {
            case 0:
               this.m_btnGetReward.visible = false;
               this.m_mcHasGet.visible = true;
               break;
            case 1:
               this.m_btnGetReward.visible = true;
               this.m_btnGetReward.enabled = true;
               this.m_mcHasGet.visible = false;
               break;
            case 2:
               this.m_btnGetReward.visible = true;
               this.m_btnGetReward.enabled = false;
               this.m_mcHasGet.visible = false;
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         OrbmentTaskModule.getInstance().requestGetReward(this.m_id);
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         OrbmentTaskModule.getInstance().openOneCountry(this.m_id);
      }
   }
}

