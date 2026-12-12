package func.springGPReward
{
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class SpringGPRewardItem extends CommonSubUI
   {
      
      private var m_mcGridVec:Vector.<F_absGrid>;
      
      private var m_btnGet:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_txtCondition:TextField;
      
      public function SpringGPRewardItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         m_mcGridVec = new Vector.<F_absGrid>();
         var _loc1_:ConfigItem = SpringGPRewardControl.getInstance().getCfgById(m_uiIndex);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(m_content["fla_mcGrid" + (_loc2_ + 1)])
            {
               m_mcGridVec.push(new F_absGrid(_loc2_ + 1,m_content["fla_mcGrid" + (_loc2_ + 1)] as MovieClip));
               _loc3_ = _loc1_.getRewardByIndex(_loc2_ + 1);
               if(_loc3_ != null)
               {
                  m_mcGridVec[_loc2_].addOrUpdateIcon(_loc3_);
                  m_mcGridVec[_loc2_].visible = true;
               }
               else
               {
                  m_mcGridVec[_loc2_].visible = false;
               }
            }
            _loc2_++;
         }
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_mcHasGet = m_content["fla_mcHasGet"] as MovieClip;
         m_txtCondition = m_content["fla_txtCondition"];
         m_txtCondition.text = StringUtil.format("消费{0}元宝可领取",_loc1_.gold);
         if(m_uiIndex == 1 || m_uiIndex == 7)
         {
            m_txtCondition.text = "任意消费可领取";
         }
         m_btnGet.addEventListener("click",onClick);
         m_btnGet.visible = false;
         m_mcHasGet.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SpringGPRewardData = SpringGPRewardControl.getInstance().rewardData;
         if(_loc2_.stateArr && int(_loc2_.stateArr[m_uiIndex]) == 1)
         {
            SpringGPRewardControl.getInstance().requestReward(m_uiIndex);
         }
         else
         {
            SpringGPRewardControl.getInstance().openNotEnoughPanel(m_uiIndex);
         }
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_content.mouseChildren = true;
         m_content.mouseEnabled = true;
         if(param1)
         {
            _loc2_ = int(param1[m_uiIndex]);
         }
         switch(_loc2_)
         {
            case 0:
               m_mcHasGet.visible = false;
               m_btnGet.enabled = false;
               m_btnGet.visible = true;
               break;
            case 1:
               m_mcHasGet.visible = false;
               m_btnGet.enabled = true;
               m_btnGet.visible = true;
               break;
            case 2:
               m_mcHasGet.visible = true;
               m_btnGet.visible = false;
         }
      }
   }
}

