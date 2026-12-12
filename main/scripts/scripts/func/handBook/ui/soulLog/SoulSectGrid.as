package func.handBook.ui.soulLog
{
   import cfg.Global;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import func.handBook.SoulSectGuideControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class SoulSectGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_txtSectName:F_label;
      
      private var m_xmlData:Object;
      
      private var m_selected:Boolean;
      
      private var m_bitmapSect:Bitmap;
      
      private var m_bitmapSectTitle:Bitmap;
      
      private var m_mcRed:MovieClip;
      
      public function SoulSectGrid(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_txtSectName = new F_label(this.m_content["fla_txtSectName"]);
         m_txtSectName.visible = false;
         this.m_mcSelect = this.m_content["fla_mcSectBg"];
         this.m_mcSelect.gotoAndStop(1);
         m_bitmapSect = new Bitmap();
         m_bitmapSect.x = 4;
         m_bitmapSect.y = 4;
         m_bitmapSect.scaleX = 0.6;
         m_bitmapSect.scaleY = 0.6;
         this.m_content.addChild(m_bitmapSect);
         m_bitmapSectTitle = new Bitmap();
         m_bitmapSectTitle.x = 11;
         m_bitmapSectTitle.y = 35;
         m_bitmapSectTitle.scaleX = 0.75;
         m_bitmapSectTitle.scaleY = 0.75;
         this.m_content.addChild(m_bitmapSectTitle);
         this.m_content.buttonMode = true;
         m_mcRed = this.m_content["fla_mcRed"];
         m_mcRed.visible = false;
         m_mcRed.mouseChildren = false;
         m_mcRed.mouseEnabled = false;
         m_mcRed.parent.removeChild(m_mcRed);
         this.m_content.addChild(m_mcRed);
         this.m_content.addEventListener("click",onMouseClick);
         this.m_content.addEventListener("mouseOut",onMouseOut);
         this.m_content.addEventListener("mouseOver",onMouseOver);
         Global.g_LocalEvents.addEventListener("SELECT_SECT_GRID_UPDATE",selectGridUpdate);
      }
      
      private function selectGridUpdate(param1:LocalEvent) : void
      {
         if(this.m_xmlData)
         {
            this.setSelectStatus();
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(this.m_xmlData && !this.m_selected)
         {
            this.m_mcSelect.gotoAndStop(1);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(this.m_xmlData && !this.m_selected)
         {
            this.m_mcSelect.gotoAndStop(2);
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(this.m_xmlData && !this.m_selected)
         {
            HandBookModule.getInstance().setSelectSectData(this.m_xmlData);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SELECT_SECT_GRID_UPDATE"));
         }
         if(SoulSectGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
      }
      
      public function resetData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         this.m_xmlData = param1;
         if(param1)
         {
            this.m_txtSectName.text = param1["Name"];
            this.setSelectStatus();
            _loc2_ = "SJ_Soul_Sect_low_" + param1["Id"];
            _loc3_ = HandBookModule.getInstance().getSoulSectLevel(int(param1["Id"]));
            if(_loc3_ == 4)
            {
               _loc2_ = "SJ_Soul_Sect_high_" + param1["Id"];
               this.m_mcRed.visible = false;
            }
            else
            {
               this.m_mcRed.visible = HandBookModule.getInstance().checkSectGridShowRed(param1);
            }
            if(_loc3_ > 0)
            {
               m_bitmapSect.filters = null;
               m_bitmapSectTitle.filters = null;
            }
            else
            {
               m_bitmapSect.filters = ColorTool.FILTER_GREY_COLOR;
               m_bitmapSectTitle.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_bitmapSect.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc2_);
            m_bitmapSectTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Sect_Title_" + param1["Id"]);
         }
         this.m_content.visible = param1;
      }
      
      private function setSelectStatus() : void
      {
         var _loc1_:Object = HandBookModule.getInstance().getSelectSectData();
         if(this.m_xmlData["Id"] == _loc1_["Id"])
         {
            m_selected = true;
            this.m_mcSelect.gotoAndStop(2);
         }
         else
         {
            m_selected = false;
            this.m_mcSelect.gotoAndStop(1);
         }
      }
   }
}

