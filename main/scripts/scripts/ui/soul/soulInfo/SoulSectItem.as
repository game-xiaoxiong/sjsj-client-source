package ui.soul.soulInfo
{
   import cfg.Global;
   import data.soul.SoulModel;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import func.handBook.ui.soulLog.SoulHeadItem;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class SoulSectItem
   {
      
      private var m_content:MovieClip;
      
      private var m_txtNeedLvl:F_label;
      
      private var m_txtBrokenDesc:F_label;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_btnBroken:SimpleButton;
      
      private var m_bitmapSect:Bitmap;
      
      private var m_bitmapSectTitle:Bitmap;
      
      private var m_soulVec:Vector.<SoulHeadItem>;
      
      public function SoulSectItem(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         this.m_content = param1;
         m_txtNeedLvl = new F_label(this.m_content["fla_txtNeedSectLvl"]);
         m_txtBrokenDesc = new F_label(this.m_content["fla_txtBrokenDesc"]);
         this.m_btnBroken = this.m_content["fla_btnBroken"] as SimpleButton;
         this.m_btnBroken.enabled = false;
         this.m_btnBroken.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnHelp = this.m_content["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         this.m_tip.tipContent = "1、武魂在满足对应魂力等级、英雄志羁绊等级和材料需求后，可进行魂力突破，解锁魂力等级上限\n\n2、突破10级后的魂解进行魂力提升的材料将更换为魂力精魄\n\n3、突破10级后的魂解进行替换时，不影响10级前的经验等级";
         this.m_soulVec = new Vector.<SoulHeadItem>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            this.m_soulVec.push(new SoulHeadItem(this.m_content["fla_mcSect"]["fla_mcSoulHead" + _loc2_],_loc2_,2));
            _loc2_++;
         }
         m_bitmapSect = new Bitmap();
         m_bitmapSect.x = 77;
         m_bitmapSect.y = 76;
         m_bitmapSect.scaleX = 0.5;
         m_bitmapSect.scaleY = 0.5;
         this.m_content.addChildAt(m_bitmapSect,2);
         m_bitmapSectTitle = new Bitmap();
         m_bitmapSectTitle.x = 83;
         m_bitmapSectTitle.y = 91;
         m_bitmapSectTitle.scaleX = 0.6;
         m_bitmapSectTitle.scaleY = 0.6;
         this.m_content.addChildAt(m_bitmapSectTitle,3);
      }
      
      public function setSectData(param1:Object, param2:int) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         switch(param2 - 10)
         {
            case 0:
               _loc4_ = 2;
               this.m_txtBrokenDesc.text = "魂力等级上限提升至12级";
               break;
            case 2:
               _loc4_ = 3;
               this.m_txtBrokenDesc.text = "魂力等级上限提升至14级";
               break;
            case 4:
               _loc4_ = 4;
               this.m_txtBrokenDesc.text = "魂力等级上限提升至15级";
         }
         this.m_txtNeedLvl.text = "Lv." + _loc4_;
         var _loc8_:String = "SJ_Soul_Sect_low_" + param1["Id"];
         if(_loc4_ == 4)
         {
            _loc8_ = "SJ_Soul_Sect_high_" + param1["Id"];
         }
         m_bitmapSect.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc8_);
         m_bitmapSectTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Sect_Title_" + param1["Id"]);
         var _loc9_:Array = [];
         var _loc5_:int = int(SoulModel.getInstance().curShowSoul.itemId);
         _loc9_.push(_loc5_);
         var _loc3_:Array = StringUtil.extractStringToIntArray(param1["SoulList"]);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            if(_loc5_ != _loc3_[_loc7_])
            {
               _loc9_.push(_loc3_[_loc7_]);
            }
            _loc7_++;
         }
         _loc6_ = 0;
         while(_loc6_ < this.m_soulVec.length)
         {
            this.m_soulVec[_loc6_].resetData(_loc9_[_loc6_],int(param1["Id"]));
            _loc6_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

