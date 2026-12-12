package ui.soul.soulInfo
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import uiComponent.text.F_label;
   
   public class SoulSectGuideItem
   {
      
      private var m_content:MovieClip;
      
      private var m_txtNeedLvl:F_label;
      
      private var m_btnBroken:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      private var m_bitmapSect:Bitmap;
      
      private var m_bitmapSectTitle:Bitmap;
      
      public function SoulSectGuideItem(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_txtNeedLvl = new F_label(this.m_content["fla_txtNeedSectLvl"]);
         m_txtNeedLvl.text = "Lv.0";
         this.m_btnBroken = this.m_content["fla_btnGoto"] as SimpleButton;
         this.m_btnBroken.addEventListener("click",clickHandler);
         m_btnClose = this.m_content["fla_btnClose"] as SimpleButton;
         this.m_btnClose.addEventListener("click",closeHandler);
         this.m_content.x = -130;
         m_bitmapSect = new Bitmap();
         m_bitmapSect.x = 87;
         m_bitmapSect.y = 77;
         m_bitmapSect.scaleX = 0.5;
         m_bitmapSect.scaleY = 0.5;
         this.m_content.addChildAt(m_bitmapSect,3);
         m_bitmapSectTitle = new Bitmap();
         m_bitmapSectTitle.x = 94;
         m_bitmapSectTitle.y = 96;
         m_bitmapSectTitle.scaleX = 0.6;
         m_bitmapSectTitle.scaleY = 0.6;
         this.m_content.addChildAt(m_bitmapSectTitle,4);
      }
      
      public function clickHandler(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().switchTab(4);
         this.visible = false;
      }
      
      public function closeHandler(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function setSectData(param1:Object, param2:int) : void
      {
         var _loc3_:String = "SJ_Soul_Sect_low_" + param1["Id"];
         param2 = HandBookModule.getInstance().getSoulSectLevel(int(param1["Id"]));
         if(param2 == 4)
         {
            _loc3_ = "SJ_Soul_Sect_high_" + param1["Id"];
         }
         this.m_txtNeedLvl.text = "Lv." + param2;
         m_bitmapSect.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc3_);
         m_bitmapSectTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Sect_Title_" + param1["Id"]);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

