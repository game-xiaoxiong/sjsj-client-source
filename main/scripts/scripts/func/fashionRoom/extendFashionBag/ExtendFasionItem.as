package func.fashionRoom.extendFashionBag
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class ExtendFasionItem
   {
      
      private static const EXTEND_BAG_ITEM:int = 6;
      
      private static const ADD_TIME_LIMIT:int = 7;
      
      private var m_content:MovieClip;
      
      private var m_btnAddTime:F_button;
      
      private var m_textRestTime:F_label;
      
      private var m_mcExtendDescribe:MovieClip;
      
      private var m_mcExtendBagVec:Vector.<OneExtendFashionBag>;
      
      private var m_mcOutofTimeTip:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_textOutofTime:F_label;
      
      private var m_isTipClose:Boolean = false;
      
      private var m_currentDescribe:int;
      
      private var m_mcAddTimeNotEnabled:F_itemTip;
      
      public function ExtendFasionItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnAddTime = new F_button(m_content["fla_btnAddTime"] as SimpleButton);
         m_mcAddTimeNotEnabled = new F_itemTip(m_content["fla_mcAddTimeNotEnabled"] as MovieClip);
         m_mcAddTimeNotEnabled.tipContent = "剩余时间6天以下才能续费";
         m_textRestTime = new F_label(m_content["fla_textRestTime"] as TextField);
         m_mcExtendDescribe = m_content["fla_mcExtendDescribe"];
         m_currentDescribe = 1;
         m_mcExtendDescribe.gotoAndStop(m_currentDescribe);
         m_mcExtendBagVec = new Vector.<OneExtendFashionBag>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_mcExtendBagVec.push(new OneExtendFashionBag(m_content["fla_mcExtendBag" + _loc1_] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_mcOutofTimeTip = m_content["fla_mcOutofTimeTip"] as MovieClip;
         m_btnClose = new F_button(m_mcOutofTimeTip["fla_btnClose"] as SimpleButton);
         m_textOutofTime = new F_label(m_mcOutofTimeTip["fla_textOutofTime"] as TextField);
         m_btnAddTime.addEventListener("click",onAddTime);
         m_btnClose.addEventListener("click",onClickClose);
      }
      
      private function onAddTime(param1:MouseEvent) : void
      {
         ExtendFashionBagControl.getInstance().openAddTimePanel();
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         for each(var _loc3_:OneExtendFashionBag in this.m_mcExtendBagVec)
         {
            _loc3_.refresh();
         }
         if(!ExtendFashionBagControl.getInstance().hasLevelUpBag())
         {
            m_currentDescribe = 4;
            m_mcExtendDescribe.gotoAndStop(m_currentDescribe);
            this.m_textRestTime.visible = false;
            this.m_btnAddTime.visible = false;
            m_mcAddTimeNotEnabled.visible = false;
            this.m_mcOutofTimeTip.visible = false;
            return;
         }
         var _loc1_:int = ExtendFashionBagControl.getInstance().restDay;
         if(_loc1_ == -2)
         {
            this.m_textRestTime.visible = false;
            _loc2_ = 3;
         }
         else if(_loc1_ == -1)
         {
            this.m_textRestTime.visible = false;
            _loc2_ = 2;
         }
         else
         {
            _loc2_ = 1;
            this.m_textRestTime.visible = true;
            this.m_textRestTime.text = _loc1_ + "天";
         }
         if(m_currentDescribe != _loc2_)
         {
            m_currentDescribe = _loc2_;
            m_mcExtendDescribe.gotoAndStop(m_currentDescribe);
         }
         if(_loc1_ < 7)
         {
            m_btnAddTime.visible = true;
            m_mcAddTimeNotEnabled.visible = false;
         }
         else
         {
            m_btnAddTime.visible = false;
            m_mcAddTimeNotEnabled.visible = true;
         }
         if(!m_isTipClose)
         {
            if(_loc1_ < 7)
            {
               m_mcOutofTimeTip.visible = true;
               if(_loc1_ == -2)
               {
                  m_textOutofTime.text = "扩展时装背包续期之后才生效";
               }
               else if(_loc1_ < 0)
               {
                  m_textOutofTime.text = "你的扩展时装背包已经过期了";
               }
               else
               {
                  m_textOutofTime.text = "你的扩展时装背包快要过期了";
               }
            }
            else
            {
               m_mcOutofTimeTip.visible = false;
            }
         }
         else
         {
            m_mcOutofTimeTip.visible = false;
         }
      }
      
      private function onClickClose(param1:MouseEvent) : void
      {
         this.m_isTipClose = true;
         this.m_mcOutofTimeTip.visible = false;
      }
   }
}

