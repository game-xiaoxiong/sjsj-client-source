package ui.adventureUnify
{
   import cfg.Global;
   import control.HintTextControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureButton;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class AdventureUnifyMap extends UIComponent
   {
      
      private var m_map:MovieClip;
      
      private var m_btnList:Vector.<AdventureButton>;
      
      private var m_closeBtn:F_button;
      
      private var m_mask:MovieClip;
      
      public function AdventureUnifyMap()
      {
         super();
         isExclusive = true;
         exclusiveType = 1;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:AdventureButton = null;
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc3_:int = 0;
         m_map = Global.g_ResourcesManager.getResForDisObj("Fla_Unify_WorldMap_Mc") as MovieClip;
         m_closeBtn = new F_button(m_map["fla_btnClose"] as SimpleButton);
         m_closeBtn.addEventListener("click",onClose);
         m_mask = m_map["fla_mcMask"] as MovieClip;
         m_btnList = new Vector.<AdventureButton>();
         _loc3_ = 1;
         while(_loc3_ < 100)
         {
            _loc2_ = "fla_btnPass" + _loc3_.toString();
            _loc4_ = "fla_mcRoute" + _loc3_.toString();
            if(m_map[_loc2_])
            {
               _loc1_ = new AdventureButton(m_map[_loc2_],m_map[_loc4_]);
               _loc1_.update(null);
               _loc1_.index = _loc3_ + 200;
               _loc1_.addEventListener("click",onBtnClick);
               m_btnList.push(_loc1_);
               this.pushMovingObject(m_map[_loc2_]);
               (m_map[_loc2_] as MovieClip).buttonMode = true;
            }
            _loc3_++;
         }
         addElement(m_map);
         AdventureUnifyControl.getInstance().openUnifyHint();
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         AdventureUnifyControl.getInstance().closePanel();
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:AdventureButton = param1.target as AdventureButton;
         if(!_loc2_.enable)
         {
            if(!_loc2_.data || !_loc2_.data.getList() || _loc2_.data.getList().length == 0)
            {
               _loc3_ = new PromptMsgCanCallBack("该区域暂未开启冒险。","提示信息");
               _loc3_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               HintTextControl.getInstance().showMsgById(1603);
            }
            return;
         }
         AdventureModel.getInstance().setGroupId(_loc2_.index);
         RoomControl.getInstance().openHallPanel(1);
      }
      
      public function openInit() : void
      {
         resetButton();
         resetMask();
      }
      
      public function resetMask() : void
      {
         if(m_mask)
         {
            m_mask.visible = AdventureUnifyControl.getInstance().m_showMask;
         }
      }
      
      private function resetButton() : void
      {
         var _loc3_:AdventureGroup = null;
         var _loc1_:Array = AdventureModel.getInstance().adventureList;
         for each(var _loc2_:AdventureButton in m_btnList)
         {
            _loc3_ = _loc1_[_loc2_.index];
            _loc2_.update(_loc3_);
         }
      }
   }
}

