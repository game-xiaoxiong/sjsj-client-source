package Palace
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataSoulPalace;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import event.MainUseEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   
   public class SoulPalaceSubPanel extends WindowPage
   {
      
      private var m_btnLink:F_button;
      
      private var m_labelVec:Vector.<F_label>;
      
      private var m_itemVec:Vector.<F_absGrid>;
      
      public function SoulPalaceSubPanel(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         if(m_content["fla_btnLink"])
         {
            this.m_btnLink = new F_button(m_content["fla_btnLink"] as SimpleButton);
         }
         this.m_labelVec = new Vector.<F_label>();
         var _loc1_:* = 1;
         while(m_content["fla_txtCount" + _loc1_])
         {
            this.m_labelVec.push(new F_label(m_content["fla_txtCount" + _loc1_++] as TextField));
         }
         this.m_itemVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(m_content["fla_mcItem" + _loc1_])
         {
            this.m_itemVec.push(new F_absGrid(_loc1_,m_content["fla_mcItem" + _loc1_++] as MovieClip));
         }
         if(m_content["fla_mcCurExp"])
         {
            this.pushMovingObject(m_content["fla_mcCurExp"]);
         }
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:PropBaseData = null;
         switch(m_index)
         {
            case DataSoulPalace.PANEL_CATCH_SOUL:
               _loc2_ = int(GameData.me.token_num);
               if(_loc2_ > 99)
               {
                  _loc2_ = 99;
               }
               this.m_labelVec[0].text = _loc2_.toString();
               break;
            case DataSoulPalace.PANEL_LEVEL_UP:
            case DataSoulPalace.PANEL_SKILL:
               this.m_labelVec[0].text = GameData.me.nowExp.toString();
               break;
            case DataSoulPalace.PANEL_SOUL_FORCE:
               _loc3_ = 0;
               while(_loc3_ < constCFG.SOUL_FORCE_ITEM.length)
               {
                  _loc4_ = int(constCFG.SOUL_FORCE_ITEM[_loc3_]);
                  _loc5_ = GameData.g_propList.getProp(_loc4_);
                  _loc2_ = int(GameData.g_goodsList.getCountByItemId(_loc4_));
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc2_;
                  }
                  this.m_itemVec[_loc3_].addOrUpdateIcon(_loc5_);
                  if(_loc2_ > 0)
                  {
                     this.m_itemVec[_loc3_].enabled = true;
                  }
                  else
                  {
                     this.m_itemVec[_loc3_].enabled = false;
                  }
                  _loc3_++;
               }
               break;
            case DataSoulPalace.PANEL_ORBMENT:
               _loc3_ = 0;
               while(_loc3_ < 7)
               {
                  _loc4_ = (_loc3_ + 1) * 1000;
                  if(_loc3_ == 5)
                  {
                     _loc4_ = 7000;
                  }
                  else if(_loc3_ == 6)
                  {
                     _loc4_ = 6000;
                  }
                  this.m_labelVec[_loc3_].text = "x" + int(GameData.g_orbmentList[_loc4_]).toString();
                  _loc3_++;
               }
               break;
            case DataSoulPalace.PANEL_WEAPON_GHOST:
               break;
            case DataSoulPalace.PANEL_MENTAL_METHOD:
               _loc3_ = 0;
               while(_loc3_ < constCFG.MENTAL_METHOD_ITEM.length)
               {
                  _loc4_ = int(constCFG.MENTAL_METHOD_ITEM[_loc3_]);
                  _loc5_ = GameData.g_propList.getProp(_loc4_);
                  this.m_itemVec[_loc3_].addOrUpdateIcon(_loc5_);
                  _loc3_++;
               }
               break;
            case DataSoulPalace.PANEL_QIHUN:
               _loc3_ = 0;
               while(_loc3_ < constCFG.QIHUN_ITEM.length)
               {
                  _loc4_ = int(constCFG.QIHUN_ITEM[_loc3_]);
                  _loc5_ = GameData.g_propList.getProp(_loc4_);
                  if(_loc5_)
                  {
                     if(_loc4_ == 100000)
                     {
                        _loc5_.curHeapNum = DataSoulPalace.getInstance().m_qiHunStone1;
                     }
                     else if(_loc4_ == 100001)
                     {
                        _loc5_.curHeapNum = DataSoulPalace.getInstance().m_qiHunStone2;
                     }
                     else if(_loc4_ == 100004)
                     {
                        _loc5_.curHeapNum = DataSoulPalace.getInstance().m_qiHunSand;
                     }
                  }
                  this.m_itemVec[_loc3_].addOrUpdateIcon(_loc5_);
                  _loc3_++;
               }
         }
      }
      
      override public function addInit() : void
      {
         if(this.m_btnLink)
         {
            this.m_btnLink.addEventListener(MouseEvent.CLICK,this.onLink);
         }
         switch(m_index)
         {
            case DataSoulPalace.PANEL_CATCH_SOUL:
               Global.g_LocalEvents.addEventListener(LocalEvent.UPDATE_TOKEN_NUM,this.onDataChanged);
               break;
            case DataSoulPalace.PANEL_LEVEL_UP:
            case DataSoulPalace.PANEL_SKILL:
               Global.g_LocalEvents.addEventListener(LocalEvent.NOW_EXP_CHANGED,this.onDataChanged);
               break;
            case DataSoulPalace.PANEL_SOUL_FORCE:
               Global.g_LocalEvents.addEventListener(LocalEvent.UPDATE_PACKBACK_NUM,this.onSoulForceChanged);
               break;
            case DataSoulPalace.PANEL_ORBMENT:
               Global.g_LocalEvents.addEventListener(LocalEvent.ORBMENT_CHANGED,this.onDataChanged);
               break;
            case DataSoulPalace.PANEL_QIHUN:
               Global.g_LocalEvents.addEventListener(LocalEvent.QIHUN_ITEM_COUNT_UPDATE,this.onDataChanged);
         }
      }
      
      override public function removeInit() : void
      {
         if(this.m_btnLink)
         {
            this.m_btnLink.removeEventListener(MouseEvent.CLICK,this.onLink);
         }
         switch(m_index)
         {
            case DataSoulPalace.PANEL_CATCH_SOUL:
               Global.g_LocalEvents.removeEventListener(LocalEvent.UPDATE_TOKEN_NUM,this.onDataChanged);
               break;
            case DataSoulPalace.PANEL_LEVEL_UP:
            case DataSoulPalace.PANEL_SKILL:
               Global.g_LocalEvents.removeEventListener(LocalEvent.NOW_EXP_CHANGED,this.onDataChanged);
               break;
            case DataSoulPalace.PANEL_SOUL_FORCE:
               Global.g_LocalEvents.removeEventListener(LocalEvent.UPDATE_PACKBACK_NUM,this.onSoulForceChanged);
               break;
            case DataSoulPalace.PANEL_ORBMENT:
               Global.g_LocalEvents.removeEventListener(LocalEvent.ORBMENT_CHANGED,this.onDataChanged);
               break;
            case DataSoulPalace.PANEL_QIHUN:
               Global.g_LocalEvents.removeEventListener(LocalEvent.QIHUN_ITEM_COUNT_UPDATE,this.onDataChanged);
         }
      }
      
      private function onSoulForceChanged(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(constCFG.SOUL_FORCE_ITEM.indexOf(_loc2_) >= 0)
         {
            this.refresh(0);
         }
      }
      
      private function onDataChanged(param1:LocalEvent) : void
      {
         this.refresh(0);
      }
      
      private function onLink(param1:MouseEvent) : void
      {
         sj_soulPalace.getInstance().closePanel();
         switch(m_index)
         {
            case DataSoulPalace.PANEL_CATCH_SOUL:
               sj_soulPalace.openHunterSoul();
               break;
            case DataSoulPalace.PANEL_SOUL_FORCE:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_TYPE_ADVENTURE));
               break;
            case DataSoulPalace.PANEL_WEAPON_GHOST:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_WEAPONGHOST));
         }
      }
      
      override public function switchToPage() : void
      {
         this.refresh(0);
      }
   }
}

