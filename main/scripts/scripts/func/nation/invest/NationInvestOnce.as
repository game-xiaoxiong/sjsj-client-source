package func.nation.invest
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   
   public class NationInvestOnce
   {
      
      private var m_content:MovieClip;
      
      private var m_control:NationInvestDataControl;
      
      private var m_btnChest:SimpleButton;
      
      private var m_btnMore:SimpleButton;
      
      private var m_btnInvest:SimpleButton;
      
      private var m_txtMaxLv:F_label;
      
      private var m_txtTotalGet:F_label;
      
      private var m_txtTotalToGet:F_label;
      
      private var m_items:Vector.<NationInvestRewardItem>;
      
      public function NationInvestOnce(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_control = NationInvestDataControl.getInstance();
         m_btnChest = m_content["fla_btnChest"] as SimpleButton;
         m_btnChest.addEventListener("click",onChest);
         m_btnMore = m_content["fla_btnMore"] as SimpleButton;
         m_btnMore.addEventListener("click",onChest);
         m_btnInvest = m_content["fla_btnInvestNow"] as SimpleButton;
         m_btnInvest.addEventListener("click",onInvest);
         m_txtMaxLv = new F_label(m_content["fla_txtMaxLevel"] as TextField);
         m_txtTotalGet = new F_label(m_content["fla_txtGoldGot"] as TextField);
         m_txtTotalToGet = new F_label(m_content["fla_txtGoldToGet"] as TextField);
         m_items = new Vector.<NationInvestRewardItem>();
         m_items.push(null);
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_items.push(new NationInvestRewardItem(_loc1_,m_content["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         onUpdateOld_new();
      }
      
      private function onInvest(param1:MouseEvent) : void
      {
         if(!m_control.has_invested)
         {
            NationInvestConfirmControl.getInstance().openPanel();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("亲，你已经投资过了");
         }
      }
      
      private function onChest(param1:MouseEvent) : void
      {
         if(!m_control.has_invested)
         {
            PromptControl.getInstance().autoDestroyText("亲，只有参加了建国投资才可以参加充值投资哦～");
            return;
         }
         NationInvestControl.getInstance().switchTab(2);
      }
      
      public function refresh() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:NationInvestDataControl = NationInvestDataControl.getInstance();
         var _loc3_:int = int(GameData.me.maxSoulLevel);
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!_loc5_.has_invested)
         {
            _loc6_ = 1;
            while(_loc6_ <= 10)
            {
               m_items[_loc6_].status = -1;
               _loc6_++;
            }
         }
         else
         {
            _loc6_ = 1;
            while(_loc6_ <= 10)
            {
               _loc7_ = int(_loc5_.reward_info[_loc6_]);
               _loc4_ = _loc6_ * 10;
               if(_loc7_ == 1)
               {
                  m_items[_loc6_].status = 1;
                  if(NationInvestDataControl.getInstance().iIs_Old_new == 0)
                  {
                     _loc1_ += _loc4_;
                  }
                  else if(_loc4_ != 100)
                  {
                     _loc1_ += _loc4_;
                  }
               }
               else if(_loc3_ < _loc4_)
               {
                  m_items[_loc6_].status = 0;
               }
               else
               {
                  m_items[_loc6_].status = 2;
                  if(NationInvestDataControl.getInstance().iIs_Old_new == 0)
                  {
                     _loc2_ += _loc4_;
                  }
                  else if(_loc4_ != 100)
                  {
                     _loc2_ += _loc4_;
                  }
               }
               _loc6_++;
            }
         }
         m_txtMaxLv.text = _loc3_.toString();
         m_txtTotalGet.text = _loc1_.toString();
         m_txtTotalToGet.text = _loc2_.toString();
         onUpdateOld_new();
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
         onUpdateOld_new();
      }
      
      private function onUpdateOld_new() : void
      {
         if(m_content == null)
         {
            return;
         }
         if(NationInvestDataControl.getInstance().iIs_Old_new == 0)
         {
            m_content["fla_mcOld"].visible = true;
            m_content["fla_mcNew"].visible = false;
         }
         else
         {
            m_content["fla_mcOld"].visible = false;
            m_content["fla_mcNew"].visible = true;
         }
         if(m_items != null)
         {
            for each(var _loc1_:NationInvestRewardItem in m_items)
            {
               if(_loc1_ != null)
               {
                  _loc1_.onSetNew();
               }
            }
         }
      }
   }
}

